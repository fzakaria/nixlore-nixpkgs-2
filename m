From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix build with libressl 3.5.x
Date: Thu, 14 Jul 2022 12:08:06 +0000
Message-ID: <181375.rc921081715@nixpkgs.nixlore.dev>
In-Reply-To: <181375.patch.a59654ade0f1@nixpkgs.nixlore.dev>
References: <181375@nixpkgs.nixlore.dev> <181375.patch.a59654ade0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181375#discussion_r921081715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -13,6 +14,15 @@ stdenv.mkDerivation rec {
>      sha256 = "1fq30imk8zd26x8066di3kpc5zyfc5z6frr3zll685zcx4dxxrlj";
>    };
>  
> +  patches = [
> +    # https://github.com/libevent/libevent/pull/1227

```suggestion
```
