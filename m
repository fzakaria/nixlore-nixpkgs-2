From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: add extraEnv argument
Date: Sun, 29 Jan 2023 19:28:22 +0000
Message-ID: <213378.rc1090039320@nixpkgs.nixlore.dev>
In-Reply-To: <213378.patch.1f27e0b77a63@nixpkgs.nixlore.dev>
References: <213378@nixpkgs.nixlore.dev> <213378.patch.1f27e0b77a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213378#discussion_r1090039320
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -29,6 +30,23 @@ in {
>        '';
>      };
>  
> +    env = mkOption {

Why does steam need local env vars? Why not use an existing NixOS option to set env vars globally?
