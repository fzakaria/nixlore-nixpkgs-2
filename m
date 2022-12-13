From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-podman-exporter: init at version 1.1.0
Date: Tue, 13 Dec 2022 16:38:51 +0000
Message-ID: <200087.rc1047418124@nixpkgs.nixlore.dev>
In-Reply-To: <200087.patch.955770c86af8@nixpkgs.nixlore.dev>
References: <200087@nixpkgs.nixlore.dev> <200087.patch.955770c86af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200087#discussion_r1047418124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/podman-exporter.nix b/pkgs/servers/monitoring/prometheus/podman-exporter.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-3Itk7c6NbSPfbu9PV/2SwDmogTJEM01AqRuV44JsMjU=";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  nativeBuildInputs = [ makeWrapper pkg-config ];
> +  buildInputs = [ btrfs-progs gpgme lvm2.dev ];

Isn't lvm2.dev automatically chosen when lvm2 is used?
