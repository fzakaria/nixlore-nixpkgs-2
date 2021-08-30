From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] elk7: 7.5.1 -> 7.10.2
Date: Mon, 30 Aug 2021 07:09:13 +0000
Message-ID: <136137.rc698245339@nixpkgs.nixlore.dev>
In-Reply-To: <136137.patch.a453405e2a7a@nixpkgs.nixlore.dev>
References: <136137@nixpkgs.nixlore.dev> <136137.patch.a453405e2a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136137#discussion_r698245339
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
> @@ -17,12 +20,12 @@ let
>    shas =
>      if enableUnfree
>      then {
> -      x86_64-linux  = "1s27bzx5y8vcd95qrw6av3fhyxb45219x9ahwaxa2cygmbpighrp";
> -      x86_64-darwin = "1ia3byir3i5qaarmcaysrg3dhnxjmxnf0m0kzyf61g9aiy87gb7q";
> +      x86_64-linux = "1s27bzx5y8vcd95qrw6av3fhyxb45219x9ahwaxa2cygmbpighrp";

```suggestion
      x86_64-linux = "sha256-O3rjtvXyJI+kRBqiz2U2OMkCIQj4E+AIHaE8N4o14R4=";
```
