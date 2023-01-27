From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Fri, 27 Jan 2023 02:10:37 +0000
Message-ID: <212801.rc1088527685@nixpkgs.nixlore.dev>
In-Reply-To: <212801.patch.cd59cd029950@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev> <212801.patch.cd59cd029950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#discussion_r1088527685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +let
> +  jar = fetchurl {
> +    url = "https://frinklang.org/frinkjar/frink.jar";
> +    sha256 = "sha256-7pYxQnnOjOSBnk0n/Jt78sNisDKTmDqxqmsPakil5ig=";
> +  };
> +in stdenv.mkDerivation rec {
> +  name = "frink";
> +  src = ./.;

Do this like ditaa

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/graphics/ditaa/default.nix
