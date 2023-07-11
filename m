From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: add wrapper
Date: Tue, 11 Jul 2023 15:37:07 +0000
Message-ID: <240639.rc1259921479@nixpkgs.nixlore.dev>
In-Reply-To: <240639.rc1255216970@nixpkgs.nixlore.dev>
References: <240639@nixpkgs.nixlore.dev> <240639.rc1255216970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240639#discussion_r1259921479
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -4,35 +4,19 @@
> [...]
>  , installShellFiles
>  , nixosTests
>  , gitUpdater
>  }:
>  
>  buildGoModule rec {
> -  pname = "lxd";
> +  pname = "lxd-unwrapped";

Repology will index both regardless of the names. See sway for example, which has both the wrapper (sway) and package (sway-unwrapped). https://repology.org/project/sway/versions

r-ryantm should continue to update the unwrapped version give the update script I added previously.
