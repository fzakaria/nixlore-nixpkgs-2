From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 03 Sep 2022 09:28:20 +0000
Message-ID: <187147.rc962129319@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc960997625@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc960997625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r962129319
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,78 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.languagetool;
> +  settingsFormat = pkgs.formats.javaProperties {};
> +in {
> +  options.services.languagetool = {
> +    enable = mkEnableOption "the LanguageTool server";

I've rebased and added `mdDoc` to the two options making use of `mkEnableOption`.
