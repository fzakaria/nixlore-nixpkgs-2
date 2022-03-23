From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/1password-gui: init at 8.6.0
Date: Wed, 23 Mar 2022 21:53:18 +0000
Message-ID: <165479.rc833753256@nixpkgs.nixlore.dev>
In-Reply-To: <165479.patch.7f1f6eeffb2b@nixpkgs.nixlore.dev>
References: <165479@nixpkgs.nixlore.dev> <165479.patch.7f1f6eeffb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165479#discussion_r833753256
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -0,0 +1,69 @@
> [...]
> +in {
> +  options = {
> +    programs._1password-gui = {
> +      enable = mkEnableOption "The 1Password Desktop application with browser integration";
> +
> +      groupId = mkOption {
> +        type = types.int;
> +        example = literalExpression "5000";

Might be more convenient to set a default and anyone who needs a different group ID to set it if need be
