From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.5 -> 3.1
Date: Mon, 10 Apr 2023 22:44:58 +0000
Message-ID: <222197.rc1162146071@nixpkgs.nixlore.dev>
In-Reply-To: <222197.patch.50c40a8f6ab8@nixpkgs.nixlore.dev>
References: <222197@nixpkgs.nixlore.dev> <222197.patch.50c40a8f6ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222197#discussion_r1162146071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -37,40 +37,9 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
> -    ./patches/weak-symbols.patch
> -    (fetchpatch {
> -      # upstream build fix against -fno-common compilers like >=gcc-10
> -      url = "https://github.com/linux-audit/audit-userspace/commit/017e6c6ab95df55f34e339d2139def83e5dada1f.patch";
> -      sha256 = "100xa1rzkv0mvhjbfgpfm72f7c4p68syflvgc3xm6pxgrqqmfq8h";
> -    })
> +    ./patches/fix-static.patch

```suggestion
    ./fix-static.patch
```
