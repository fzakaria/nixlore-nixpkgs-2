From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password: init
Date: Tue, 29 Mar 2022 02:48:46 +0000
Message-ID: <165806.rc837007409@nixpkgs.nixlore.dev>
In-Reply-To: <165806.rc836904208@nixpkgs.nixlore.dev>
References: <165806@nixpkgs.nixlore.dev> <165806.rc836904208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165806#discussion_r837007409
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password.nix b/nixos/modules/programs/_1password.nix
> @@ -0,0 +1,46 @@
> [...]
> +in {
> +  options = {
> +    programs._1password = {
> +      enable = mkEnableOption "The 1Password CLI tool with biometric unlock and integration with the 1Password GUI.";
> +
> +      groupId = mkOption {
> +        type = types.int;
> +        example = literalExpression "5001";

I will research this. I'm not as familiar with this aspect of 1Password as I am with the GUI.
