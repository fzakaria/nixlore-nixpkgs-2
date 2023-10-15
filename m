From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sun, 15 Oct 2023 00:00:25 +0000
Message-ID: <259855.rc1359689920@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1359689920
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    desktopName = "${displayname}";
> +    exec = "/opt/${pname}/cli/bin/xpipe open %U";
> +    genericName = "Shell connection hub";
> +    icon = "/opt/${pname}/logo.png";
> +    name = "${displayname}";
> +  };
> +
> +  installPhase = ''

Remember `runHook preInstall` and `runHook postInstall`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages
