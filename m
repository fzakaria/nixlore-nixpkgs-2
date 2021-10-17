From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] synology-drive: init at 3.0.1-12674
Date: Sun, 17 Oct 2021 12:54:52 +0000
Message-ID: <141977.rc730411172@nixpkgs.nixlore.dev>
In-Reply-To: <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev> <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977#discussion_r730411172
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    url =
> +      "https://global.download.synology.com/download/Utility/SynologyDriveClient/${version}/Ubuntu/Installer/x86_64/synology-drive-client-${subVersion}.x86_64.deb";
> +    sha256 = "1yyv6zgszsym22kf4jvlan7n9lw09fw24fyrh7c8pzbb2029gp8a";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook dpkg ];
> +
> +  buildInputs = [ glibc gnome.nautilus ];

I suppose `glibc` is implied by stdenv..
