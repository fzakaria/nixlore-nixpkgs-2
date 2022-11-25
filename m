From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeblocksFull: 20.03 -> unstable-2023-01-17
Date: Fri, 25 Nov 2022 16:51:38 +0000
Message-ID: <194674.rc1032602468@nixpkgs.nixlore.dev>
In-Reply-To: <194674.patch.7b8093a01a6f@nixpkgs.nixlore.dev>
References: <194674@nixpkgs.nixlore.dev> <194674.patch.7b8093a01a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194674#discussion_r1032602468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
> @@ -1,81 +1,91 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/codeblocks/Sources/${version}/codeblocks-${version}.tar.xz";
> -    sha256 = "1idaksw1vacmm83krxh5zlb12kad3dkz9ixh70glw1gaibib7vhm";
> +  src = fetchFromGitHub {
> +    owner = "arnholm";
> +    repo = "codeblocks_sfmirror";
> +    rev = "4d3041fe5201173effe1bda2c8db274f74ff47b2";
> +    leaveDotGit = true;

Why do we need this? Can we patch instead?
