From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Fri, 16 Dec 2022 03:02:19 +0000
Message-ID: <205712.rc1050327365@nixpkgs.nixlore.dev>
In-Reply-To: <205712.rc1047440726@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.rc1047440726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1050327365
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -0,0 +1,87 @@
> [...]
> +{
> +  options = {
> +    services.atuin = {
> +      enable = mkEnableOption (mdDoc "Enable server for shell history sync with atuin.");
> +
> +      openRegistration = mkOption {
> +        type = types.bool;
> +        default = true;

Agree -- switched default to `false` to match upstream defaults.
