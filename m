From: "maggicl" <maggicl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 18:36:51 +0000
Message-ID: <132407.rc681188499@nixpkgs.nixlore.dev>
In-Reply-To: <132407.rc680951541@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.rc680951541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r681188499
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autosuspend.nix b/nixos/modules/services/misc/autosuspend.nix
> @@ -0,0 +1,54 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.autosuspend;
> +  settingsFormat = pkgs.formats.ini {};
> +in {
> +  options.services.autosuspend = {
> +    enable = mkOption {

I wasn't. To be honest I just followed an example from Nix Pills on how to create a basic module, and mkEnableOption wasn't covered there
