From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: 1.1.0 -> 1.1.1
Date: Sat, 20 Nov 2021 21:30:32 +0000
Message-ID: <146785.rc753716572@nixpkgs.nixlore.dev>
In-Reply-To: <146785.patch.30632db50a85@nixpkgs.nixlore.dev>
References: <146785@nixpkgs.nixlore.dev> <146785.patch.30632db50a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146785#discussion_r753716572
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
> @@ -1,15 +1,14 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "f3d";
> -  version = "1.1.0";
> +  version = "1.1.1";
>  
> -  src = fetchFromGitLab {
> -    domain = "gitlab.kitware.com";
> -    owner = "f3d";

There is a message at the top of the repository indicating the migration: https://gitlab.kitware.com/f3d/f3d
