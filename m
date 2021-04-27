From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soldat-unstable: unstable-2021-02-09 -> unstable-2021-04-27
Date: Tue, 27 Apr 2021 11:41:08 +0000
Message-ID: <120838.rc621126968@nixpkgs.nixlore.dev>
In-Reply-To: <120838.patch.712f49a053e3@nixpkgs.nixlore.dev>
References: <120838@nixpkgs.nixlore.dev> <120838.patch.712f49a053e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120838#discussion_r621126968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/soldat-unstable/default.nix b/pkgs/games/soldat-unstable/default.nix
> @@ -39,30 +39,21 @@ in
> [...]
>  
>    buildInputs = [ SDL2 freetype physfs openal gamenetworkingsockets ];
>    runtimeDependencies = [ xorg.libX11 ];
>  
> -  patches = [
> -    # fix an argument parsing issue which prevents
> -    # us from passing nix store paths to soldat
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
