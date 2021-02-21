From: "potan" <potan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol: 10 -> 14
Date: Sun, 21 Feb 2021 13:57:02 +0000
Message-ID: <113724.rc579811103@nixpkgs.nixlore.dev>
In-Reply-To: <113724.rc579592570@nixpkgs.nixlore.dev>
References: <113724@nixpkgs.nixlore.dev> <113724.rc579592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113724#discussion_r579811103
X-GitHub-Login: potan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/hol/default.nix b/pkgs/applications/science/logic/hol/default.nix
> @@ -46,8 +46,8 @@ stdenv.mkDerivation {
>      cd ${holsubdir}
>  
>      substituteInPlace tools/Holmake/Holmake_types.sml \
> -      --replace "\"/bin/mv\"" "\"mv\"" \
> -      --replace "\"/bin/cp\"" "\"cp\""
> +      --replace "\"/bin/" "\"" \

This code from Holmake test works correct.

all:
	$(CP) Holmakefile output
