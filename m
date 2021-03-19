From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haxe: add 4.2.1 and update default version
Date: Fri, 19 Mar 2021 20:27:33 +0000
Message-ID: <116953.rc597956357@nixpkgs.nixlore.dev>
In-Reply-To: <116953.patch.520698f4d5f8@nixpkgs.nixlore.dev>
References: <116953@nixpkgs.nixlore.dev> <116953.patch.520698f4d5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116953#discussion_r597956357
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
> @@ -32,7 +34,7 @@ stdenv.mkDerivation rec {
>      description = "A high-level dynamically typed programming language";
>      homepage = "https://nekovm.org";
>      license = licenses.lgpl21;
> -    maintainers = [ maintainers.marcweber ];
> +    maintainers = [ maintainers.marcweber maintainers.locallycompact ];

```suggestion
    maintainers = with maintainers; [ marcweber locallycompact ];
```
