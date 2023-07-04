From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting: update udev rules
Date: Tue, 04 Jul 2023 19:30:39 +0000
Message-ID: <225055.rc1252305252@nixpkgs.nixlore.dev>
In-Reply-To: <225055.rc1249566859@nixpkgs.nixlore.dev>
References: <225055@nixpkgs.nixlore.dev> <225055.rc1249566859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225055#discussion_r1252305252
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
> @@ -2,8 +2,15 @@
>  
>  with lib;
>  {
> -  options.hardware.wooting.enable =
> -    mkEnableOption (lib.mdDoc "support for Wooting keyboards");
> +  options.hardware.wooting.enable = mkOption {

Good point about the default. I changed it to disabled.
