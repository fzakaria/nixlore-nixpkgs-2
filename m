From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Tue, 31 Aug 2021 12:14:57 +0000
Message-ID: <135284.rc699263347@nixpkgs.nixlore.dev>
In-Reply-To: <135284.patch.525846372100@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.patch.525846372100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r699263347
X-GitHub-Login: aanderse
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

@legendofmiracles - in NixOS we call this option `openFirewall`. Aside from that, this module LGTM :+1:
