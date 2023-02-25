From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 25 Feb 2023 15:47:52 +0000
Message-ID: <216245.rc1117941247@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1117927458@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1117927458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1117941247
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,48 @@
> [...]
> +{
> +  options = {
> +    services.linux-enable-ir-emitter = {
> +      enable = mkEnableOption (mdDoc "Linux Enable IR Emitter");
> +
> +      package = mkPackageOptionMD pkgs "linux-enable-ir-emitter" {} // {
> +        description = mdDoc ''
> +          Package to use for the Linux Enable IR Emitter service.

I'll add it to the `enable` text. Also we shouldn't necessarily enable the service as not all laptops need configuring for the IR cam to work.
