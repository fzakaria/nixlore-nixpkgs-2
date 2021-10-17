From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for cross compiling to ESP MCUs
Date: Sun, 17 Oct 2021 17:51:29 +0000
Message-ID: <112401.rc730452134@nixpkgs.nixlore.dev>
In-Reply-To: <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev> <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401#discussion_r730452134
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -137,6 +137,19 @@ rec {
>      libc = "newlib";
>    };
>  
> +  esp8266 = {
> +    config = "xtensa-lx106-elf";

Could also be
```suggestion
    config = "xtensa-esp8266-elf";
```
