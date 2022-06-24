From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Fri, 24 Jun 2022 23:48:20 +0000
Message-ID: <178896.rc906551850@nixpkgs.nixlore.dev>
In-Reply-To: <178896.patch.cdecf66640f2@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.patch.cdecf66640f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906551850
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ldtk/default.nix b/pkgs/applications/editors/ldtk/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/deepnight/ldtk/releases/download/v${version}/ubuntu-distribution.zip";
> +    sha256 = "sha256-qw7+4k4IH2+9DX4ny8EBbSlyXBrk/y91W04+zWPGupk=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  buildInputs = [ appimage-run ];

Why use a pre-built AppImage at all? Wouldn't it be better to compile the package from the source?
