From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting: update udev rules
Date: Tue, 04 Jul 2023 19:30:01 +0000
Message-ID: <225055.rc1252305037@nixpkgs.nixlore.dev>
In-Reply-To: <225055.rc1249566859@nixpkgs.nixlore.dev>
References: <225055@nixpkgs.nixlore.dev> <225055.rc1249566859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225055#discussion_r1252305037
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

My intention here was to add the following clarification:

> Note that users must be in the "input" group for udev rules to apply.

Is there a better way to do this?
