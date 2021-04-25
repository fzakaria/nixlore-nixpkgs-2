From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Sun, 25 Apr 2021 20:30:57 +0000
Message-ID: <120341.rc619873127@nixpkgs.nixlore.dev>
In-Reply-To: <120341.rc619556673@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev> <120341.rc619556673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#discussion_r619873127
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
> @@ -12,36 +12,37 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "stm32cubemx";
> +  iconame = "STM32CubeMX";

Ah, good point! I moved it to the let in :)
