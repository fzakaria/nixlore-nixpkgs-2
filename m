From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Mon, 15 Mar 2021 23:45:36 +0000
Message-ID: <116302.rc594764779@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.94d7884fb648@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.94d7884fb648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r594764779
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
> @@ -4,11 +4,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "neko";
> -  version = "2.2.0";
> +  version = "v2-3-0";

```suggestion
  version = "2.3.0";
```
