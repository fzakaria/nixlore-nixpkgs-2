From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk: fix build
Date: Mon, 24 Jan 2022 06:24:40 +0000
Message-ID: <156208.rc790442786@nixpkgs.nixlore.dev>
In-Reply-To: <156208.patch.8d530c676a53@nixpkgs.nixlore.dev>
References: <156208@nixpkgs.nixlore.dev> <156208.patch.8d530c676a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156208#discussion_r790442786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
> @@ -46,6 +46,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    patches = [
> +    # Fix missing pthread_compat.h

```suggestion
    # Fix missing pthread_compat.h, see https://github.com/intel/linux-sgx/pull/784
```
