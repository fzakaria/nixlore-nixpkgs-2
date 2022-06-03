From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: move fetchpatch documentation to fetcher documentation
Date: Fri, 03 Jun 2022 11:27:40 +0000
Message-ID: <176082.rc888857798@nixpkgs.nixlore.dev>
In-Reply-To: <176082.patch.1cefcfab2d3e@nixpkgs.nixlore.dev>
References: <176082@nixpkgs.nixlore.dev> <176082.patch.1cefcfab2d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176082#discussion_r888857798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -538,16 +538,7 @@ If you do need to do create this sort of patch file, one way to do so is with gi
> [...]
> -- `stripLen`: Remove the first `stripLen` components of pathnames in the patch.
> -- `extraPrefix`: Prefix pathnames by this string.
> -- `excludes`: Exclude files matching these patterns (applies after the above arguments).
> -- `includes`: Include only files matching these patterns (applies after the above arguments).
> -- `revert`: Revert the patch.
> -
> -Note that because the checksum is computed after applying these effects, using or modifying these arguments will have no effect unless the `sha256` argument is changed as well.
> +If a patch is available online but does not cleanly apply, it can be modified in some fixed ways by using additional optional arguments for `fetchpatch`. Check [](#fetchpatch) for details.

Maybe this should be moved before “Otherwise, you can add a `.patch` file to the `nixpkgs` repository.”
