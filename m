From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc_pre: 1.1pre17 -> 1.1pre18
Date: Mon, 28 Jun 2021 06:32:09 +0000
Message-ID: <128479.rc659512496@nixpkgs.nixlore.dev>
In-Reply-To: <128479.patch.d71d7ecef167@nixpkgs.nixlore.dev>
References: <128479@nixpkgs.nixlore.dev> <128479.patch.d71d7ecef167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128479#discussion_r659512496
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinc/pre.nix b/pkgs/tools/networking/tinc/pre.nix
> @@ -2,12 +2,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "tinc";
> -  version = "1.1pre17";
> +  version = "1.1pre18";
>  
>    src = fetchgit {
>      rev = "refs/tags/release-${version}";
>      url = "git://tinc-vpn.org/tinc";

works with proxies and is encrypted:

```suggestion
    url = "https://tinc-vpn.org/git/tinc";
```
