From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Sat, 06 Nov 2021 14:25:17 +0000
Message-ID: <144141.rc744130615@nixpkgs.nixlore.dev>
In-Reply-To: <144141.rc742036373@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev> <144141.rc742036373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#discussion_r744130615
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fscryptctl/legacy.nix b/pkgs/os-specific/linux/fscryptctl/legacy.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>        As fscryptctl is intended for advanced users, you should read the kernel
>        documentation for filesystem encryption before using fscryptctl.
>      '';
> -    inherit (src.meta) homepage;
> +    inherit (src.meta) homepage changelog;

Oops, right, that package (`fscryptctl-experimental`) should be dropped (I forgot to include my GH handle in the TODO which I use to find them)  and it seems like I forgot the `$` in the `fscryptctl` package. I've opened #144885 if that helps. You can also include it in this PR if you want.
