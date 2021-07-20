From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: private -> public
Date: Tue, 20 Jul 2021 04:04:04 +0000
Message-ID: <129559.rc672789446@nixpkgs.nixlore.dev>
In-Reply-To: <129559.patch.38e1dbd942d6@nixpkgs.nixlore.dev>
References: <129559@nixpkgs.nixlore.dev> <129559.patch.38e1dbd942d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559#discussion_r672789446
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -6,17 +6,19 @@ let
> [...]
>    options.services.thelounge = {
>      enable = mkEnableOption "The Lounge web IRC client";
>  
> -    private = mkOption {
> +    public = mkOption {
>        type = types.bool;
> -      default = false;
> +      default = true;

```suggestion
      default = false;
```
