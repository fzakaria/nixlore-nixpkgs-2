From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: init at 1.1.3
Date: Sun, 26 Jun 2022 13:38:34 +0000
Message-ID: <178896.rc906816950@nixpkgs.nixlore.dev>
In-Reply-To: <178896.rc906551850@nixpkgs.nixlore.dev>
References: <178896@nixpkgs.nixlore.dev> <178896.rc906551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178896#discussion_r906816950
X-GitHub-Login: felschr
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

I'd rather have this built from source, too. I don't think I can accomplish it with my current abilities & time, though.
