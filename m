From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ligo: 0.60.0 -> 0.64.2
Date: Tue, 02 May 2023 14:54:27 +0000
Message-ID: <228539.rc1182668480@nixpkgs.nixlore.dev>
In-Reply-To: <228539.patch.3584ce2fa914@nixpkgs.nixlore.dev>
References: <228539@nixpkgs.nixlore.dev> <228539.patch.3584ce2fa914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228539#discussion_r1182668480
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
> @@ -1,37 +1,48 @@
> [...]
> +      --package wasmer-c-api \
> +      --no-default-features \
> +      --features singlepass,cranelift,wat,middlewares,universal \
> +      --release
>    '';
>  
> -  doCheck = true;
> +  installPhase = ''

```suggestion
  installPhase = ''
```
runHook missing
