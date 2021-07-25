From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceship-prompt: init module
Date: Sun, 25 Jul 2021 13:12:35 +0000
Message-ID: <131411.rc676144625@nixpkgs.nixlore.dev>
In-Reply-To: <131411.patch.379606883853@nixpkgs.nixlore.dev>
References: <131411@nixpkgs.nixlore.dev> <131411.patch.379606883853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131411#discussion_r676144625
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/spaceship-prompt.nix b/nixos/modules/programs/zsh/spaceship-prompt.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +let
> +  cfg = config.programs.zsh.spaceship-prompt;
> +in {
> +  options = {
> +    programs.zsh.spaceship-prompt = {
> +      enable = mkEnableOption "spaceship-prompt";
> +      package = mkOption {

There is only one option with no variants. This option seems pointless.
