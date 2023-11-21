From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Tue, 21 Nov 2023 09:20:33 +0000
Message-ID: <255192.rc1400260352@nixpkgs.nixlore.dev>
In-Reply-To: <255192.patch.537176760c8f@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev> <255192.patch.537176760c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#discussion_r1400260352
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/12/mangle-NIX_STORE-in-__FILE__.patch b/pkgs/development/compilers/gcc/patches/12/mangle-NIX_STORE-in-__FILE__.patch
> @@ -0,0 +1,85 @@
> [...]
> +
> +  -fmacro-prefix-map=/nix/store/$hash1-nlohmann-json-ver=/nix/store/eeee.eee-nlohmann-json-ver
> +  -fmacro-prefix-map=/nix/...
> +
> +In practice it quickly exhausts argument lengtth limit due to `gcc`
> +deficiency: https://gcc.gnu.org/PR111527
> +
> +Until it;s fixed let's hardcode header mangling if $NIX_STORE variable

```suggestion
Until it's fixed let's hardcode header mangling if $NIX_STORE variable
```
