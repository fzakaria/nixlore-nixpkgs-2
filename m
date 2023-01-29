From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steam: add extraEnv argument
Date: Sun, 29 Jan 2023 21:00:02 +0000
Message-ID: <213378.rc1090050597@nixpkgs.nixlore.dev>
In-Reply-To: <213378.rc1090039320@nixpkgs.nixlore.dev>
References: <213378@nixpkgs.nixlore.dev> <213378.rc1090039320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213378#discussion_r1090050597
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -29,6 +30,23 @@ in {
>        '';
>      };
>  
> +    env = mkOption {

See the example; these are env vars you might want to set for all games but not system-wide.
