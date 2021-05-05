From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siege: 4.0.8 -> 4.0.9
Date: Wed, 05 May 2021 20:34:12 +0000
Message-ID: <121784.rc626878762@nixpkgs.nixlore.dev>
In-Reply-To: <121784.patch.427a089f7fd0@nixpkgs.nixlore.dev>
References: <121784@nixpkgs.nixlore.dev> <121784.patch.427a089f7fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121784#discussion_r626878762
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/siege/default.nix b/pkgs/tools/networking/siege/default.nix
> @@ -32,8 +32,9 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "HTTP load tester";
> +    homepage = "    homepage = "https://github.com/Instagram/libcst";";

```suggestion
    homepage ="https://www.joedog.org/siege-home/";
```
