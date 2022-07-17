From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 4.16 -> 4.17
Date: Sun, 17 Jul 2022 01:50:28 +0000
Message-ID: <171044.rc922758008@nixpkgs.nixlore.dev>
In-Reply-To: <171044.patch.71de52b41d2b@nixpkgs.nixlore.dev>
References: <171044@nixpkgs.nixlore.dev> <171044.patch.71de52b41d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171044#discussion_r922758008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -17,12 +17,12 @@ let
> [...]
> -      version = "4.16";
> +      version = "4.17";
>  
>        src = fetchgit {
>          url = "https://review.coreboot.org/coreboot";
> -        rev = version;
> -        sha256 = "073n8yid3v0l9wgwnrdqrlgzaj9mnhs33a007dgr7xq3z0iw3i52";
> +        rev = "8da4bfe5b573f395057fbfb5a9d99b376e25c2a4";

```suggestion
        rev = version;
```
https://review.coreboot.org/plugins/gitiles/coreboot/+/refs/tags/4.17
