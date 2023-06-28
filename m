From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: 1.9.4 -> 1.10.3
Date: Wed, 28 Jun 2023 12:03:09 +0000
Message-ID: <240310.rc1245109313@nixpkgs.nixlore.dev>
In-Reply-To: <240310.patch.0506291517d9@nixpkgs.nixlore.dev>
References: <240310@nixpkgs.nixlore.dev> <240310.patch.0506291517d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240310#discussion_r1245109313
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -13,13 +13,13 @@
> [...]
> +  version = "1.10.3";
>  
>    src = fetchFromGitHub {
>      owner = "Dummerle";
>      repo = "Rare";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-+STwVsDdvjP7HaqmaQVug+6h0n0rw/j4LGQQSNdLVQQ=";
> +    sha256 = "sha256-7KER9gCpqjEKikQTVHsvwX6efCb9L0ut6OBjjLBW2tI=";

```suggestion
    hash = "sha256-7KER9gCpqjEKikQTVHsvwX6efCb9L0ut6OBjjLBW2tI=";
```
