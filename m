From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Thu, 18 Aug 2022 16:38:39 +0000
Message-ID: <187147.rc949371864@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc948780132@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc948780132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r949371864
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,82 @@
> [...]
> +  options.services.languagetool = {
> +    enable = mkOption {
> +      type = types.bool;
> +      example = true;
> +      default = false;
> +      description = ''
> +        Start the HTTP LanguageTool server.
> +      '';

it's a marker function that tells the documentation system to render the following string using [nixpkgs markdown rules](https://nixos.org/manual/nixpkgs/stable/#sec-contributing-markup) instead of docbook. in the case of this option just adding the marker would be sufficient :)
