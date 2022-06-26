From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Sun, 26 Jun 2022 23:50:06 +0000
Message-ID: <178749.rc906888546@nixpkgs.nixlore.dev>
In-Reply-To: <178749.rc906884260@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.rc906884260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r906888546
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -9,19 +9,22 @@
> [...]
> +, mesa
> +, ninja
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "kmscon";
> -  version = "unstable-2018-09-07";
> +  version = "v9.0.0";

Ah, good point, I should have checked that. Fixed.
