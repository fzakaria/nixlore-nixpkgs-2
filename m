From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sun, 09 Oct 2022 13:30:39 +0000
Message-ID: <192671.rc990789273@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990789273
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,105 @@
> [...]
> +let
> +  cfg = config.security.please;
> +  ini = pkgs.formats.ini { };
> +in
> +{
> +  options.security.please = {
> +    enable = mkEnableOption (mdDoc ''
> +      please, a tool which allows non-root users to execute commands as root

Just as `root`? If so, not really a `sudo` clone.
