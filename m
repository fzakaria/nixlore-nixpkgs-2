From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Sun, 29 Aug 2021 15:49:32 +0000
Message-ID: <135284.rc698034913@nixpkgs.nixlore.dev>
In-Reply-To: <135284.patch.525846372100@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.patch.525846372100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r698034913
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/weylus.nix b/nixos/modules/programs/weylus.nix
> @@ -0,0 +1,46 @@
> [...]
> +  options.programs.weylus = with types; {
> +    enable = mkEnableOption "weylus";
> +
> +    openPorts = mkOption {
> +      type = bool;
> +      default = false;
> +      description = ''
> +        Open ports needed for the functionality of the program

Missing period.
