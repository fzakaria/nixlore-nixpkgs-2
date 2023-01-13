From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 15:36:26 +0000
Message-ID: <210469.rc1069602049@nixpkgs.nixlore.dev>
In-Reply-To: <210469.rc1069535326@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.rc1069535326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069602049
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,90 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.gmediarender;
> +in
> +{
> +  options.services.gmediarender = {
> +    enable = mkEnableOption (mdDoc "Enable gmediarender DLNA renderer service");

Sorry, when applying this I was paying more attention to the `mdDoc` that caused the problem with the manual build than the wording change (even though i noticed it and figured that was why you made it).
