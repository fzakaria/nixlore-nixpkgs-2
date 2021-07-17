From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debugedit-unstable: init at e04296ddf / 2021-07-05
Date: Sat, 17 Jul 2021 13:54:28 +0000
Message-ID: <130419.rc671700443@nixpkgs.nixlore.dev>
In-Reply-To: <130419.patch.ed443e2213ee@nixpkgs.nixlore.dev>
References: <130419@nixpkgs.nixlore.dev> <130419.patch.ed443e2213ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130419#discussion_r671700443
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/debugedit/default.nix b/pkgs/development/tools/misc/debugedit/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  preBuild = ''
> +    patchShebangs scripts/find-debuginfo.in
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "debugedit provides programs and scripts for creating debuginfo and source file distributions, collect build-ids and rewrite source paths in DWARF data for debugging, tracing and profiling.";

According to contributing.md:

> meta.description should:
>    Be capitalized.
>    Not start with the package name.
>    Not have a period at the end.
