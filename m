From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iay: Fix iay package option
Date: Thu, 05 Jan 2023 18:30:13 +0000
Message-ID: <209188.rc1062773421@nixpkgs.nixlore.dev>
In-Reply-To: <209188.rc1062764656@nixpkgs.nixlore.dev>
References: <209188@nixpkgs.nixlore.dev> <209188.rc1062764656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209188#discussion_r1062773421
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
> @@ -6,7 +6,7 @@ let
>  in {
>    options.programs.iay = {
>      enable = mkEnableOption (lib.mdDoc "iay");
> -    package = mkPackageOption pkgs "iay" {};
> +    package = mkPackageOption pkgs (lib.mkDoc "iay") {};

See [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/option-declarations.section.md#mkpackageoption-mkpackageoptionmd-sec-option-declarations-util-mkpackageoption).
