From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numworks: init udev rules and module
Date: Wed, 02 Sep 2020 10:49:17 +0000
Message-ID: <96831.rc481977268@nixpkgs.nixlore.dev>
In-Reply-To: <96831.rc480868824@nixpkgs.nixlore.dev>
References: <96831@nixpkgs.nixlore.dev> <96831.rc480868824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96831#discussion_r481977268
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/numworks.nix b/nixos/modules/services/misc/numworks.nix
> @@ -0,0 +1,28 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.numworks;
> +in {
> +
> +  ###### interface
> +
> +  options = {

Yep, I've removed the module.
