From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: move fetchpatch documentation to fetcher documentation
Date: Fri, 03 Jun 2022 11:33:47 +0000
Message-ID: <176082.rc888861354@nixpkgs.nixlore.dev>
In-Reply-To: <176082.patch.1cefcfab2d3e@nixpkgs.nixlore.dev>
References: <176082@nixpkgs.nixlore.dev> <176082.patch.1cefcfab2d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176082#discussion_r888861354
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -26,8 +26,19 @@ stdenv.mkDerivation {
>  
>  The main difference between `fetchurl` and `fetchzip` is in how they store the contents. `fetchurl` will store the unaltered contents of the URL within the Nix store. `fetchzip` on the other hand, will decompress the archive for you, making files and directories directly accessible in the future. `fetchzip` can only be used with archives. Despite the name, `fetchzip` is not limited to .zip files and can also be used with any tarball.
>  
> +## `fetchpatch` {#fetchpatch}

There should be an empty line after the heading to match the other sections.
