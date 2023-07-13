From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 21:04:32 +0000
Message-ID: <228973.rc1263053433@nixpkgs.nixlore.dev>
In-Reply-To: <228973.rc1263035266@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.rc1263035266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263053433
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +  betterspades-v.sha256 = "0hkqnhay73f4q6bxw86r22l30hw7spd89mzxwbigvv61mjgnrrkb";
> +
> +  srcs =
> +    let
> +      ver = {
> +        ini.commit = "d6e9d1ba68148060d5614145eb566b94fc0d532f";
> +        ini.c.sha256 = "1015cwdrikhp4laas13rykq7vf8pbg1546api0iiy4qwm6fgx169";
> +        ini.h.sha256 = "0pafrbqs7s73p6dfnbfn8icnphbl3wj0xh8327fwxy0pldhj0d5m";

idk, that is what nix-prefetch gives
should I convert it through nix-hash?
