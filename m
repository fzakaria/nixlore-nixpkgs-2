From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/i3lock: i3lock program with u2fSupport option
Date: Sun, 18 Dec 2022 20:17:56 +0000
Message-ID: <205578.rc1051659178@nixpkgs.nixlore.dev>
In-Reply-To: <205578.patch.1cd6b0681e36@nixpkgs.nixlore.dev>
References: <205578@nixpkgs.nixlore.dev> <205578.patch.1cd6b0681e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205578#discussion_r1051659178
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/i3lock.nix b/nixos/modules/programs/i3lock.nix
> @@ -0,0 +1,58 @@
> [...]
> +  options = {
> +    programs.i3lock = {
> +      enable = mkEnableOption (mdDoc "i3lock");
> +      package = mkOption {
> +        type        = types.package;
> +        default     = pkgs.i3lock;
> +        defaultText = literalExpression "pkgs.i3lock";
> +        example     = literalExpression ''

literalExample I think
