From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Tue, 27 Apr 2021 16:17:41 +0000
Message-ID: <120341.rc621376456@nixpkgs.nixlore.dev>
In-Reply-To: <120341.rc621172466@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev> <120341.rc621172466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#discussion_r621376456
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
> @@ -1,47 +1,52 @@
> [...]
> +  iconame = "STM32CubeMX";
>  in
>  stdenv.mkDerivation rec {
>    pname = "stm32cubemx";
>    inherit version;
>  
>  
>    src = fetchzip {

Ah right, it works because of `rec`. Done!
