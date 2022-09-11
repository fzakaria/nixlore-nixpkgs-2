From: "MGlolenstine" <MGlolenstine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pizarra: init at 1.7.3
Date: Sun, 11 Sep 2022 07:31:15 +0000
Message-ID: <190190.rc967775652@nixpkgs.nixlore.dev>
In-Reply-To: <190190.rc967684683@nixpkgs.nixlore.dev>
References: <190190@nixpkgs.nixlore.dev> <190190.rc967684683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190190#discussion_r967775652
X-GitHub-Login: MGlolenstine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pizarra/default.nix b/pkgs/applications/graphics/pizarra/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "categulario";
> +    repo = "pizarra-gtk";
> +    rev = "v${version}";
> +    sha256 = "sha256-XP+P2w6s47JQV4spKeMKe/Ktxid7uokGYH4IEJ5VHSc=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook glib pkg-config gdk-pixbuf ];

`glib` isn't needed for compilation, as it compiles successfully and runs fine.
