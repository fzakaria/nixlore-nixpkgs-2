From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 14:43:39 +0000
Message-ID: <241528.rc1255935828@nixpkgs.nixlore.dev>
In-Reply-To: <241528.rc1255819365@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.rc1255819365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1255935828
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,136 @@
> [...]
> +  ...
> +}: let
> +  cfg = config.programs.direnv;
> +in {
> +
> +  options.programs.direnv = {
> +
> +    enable = lib.mkOption {

Added for enable
