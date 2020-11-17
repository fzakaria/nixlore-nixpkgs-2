From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.12.6 -> 4.13.0
Date: Tue, 17 Nov 2020 21:08:39 +0000
Message-ID: <99059.rc525525566@nixpkgs.nixlore.dev>
In-Reply-To: <99059.patch.60425b0f13af@nixpkgs.nixlore.dev>
References: <99059@nixpkgs.nixlore.dev> <99059.patch.60425b0f13af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99059#discussion_r525525566
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -42,11 +43,11 @@ with stdenv.lib;
> [...]
>    pname = "samba";
> -  version = "4.12.6";
> +  version = "4.13.0";
>  
>    src = fetchurl {
>      url = "mirror://samba/pub/samba/stable/${pname}-${version}.tar.gz";
> -    sha256 = "1v3cmw40csmi3jd8mhlx4bm7bk4m0426zkyin7kq11skwnsrna02";
> +    sha256 = "1xp7mmy5a892g5c56n7zz3l2kbgyrqn3y50lqq5aa2nvx2p547gi";

```suggestion
    sha256 = "1d7j79c8aggwiv90y2q1yz63d9p5n4paq0fsbdvqpn05d8wn8r17";
```
