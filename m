From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Thu, 02 Sep 2021 02:18:45 +0000
Message-ID: <135284.rc700694128@nixpkgs.nixlore.dev>
In-Reply-To: <135284.rc699263347@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.rc699263347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r700694128
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/weylus.nix b/nixos/modules/programs/weylus.nix
> @@ -0,0 +1,46 @@
> [...]
> +let
> +  cfg = config.programs.weylus;
> +in
> +{
> +  options.programs.weylus = with types; {
> +    enable = mkEnableOption "weylus";
> +
> +    openPorts = mkOption {

I don't know how I overlooked this for 2 days straight 😅, thanks for the review.
