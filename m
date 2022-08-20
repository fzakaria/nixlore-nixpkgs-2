From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 20 Aug 2022 14:01:07 +0000
Message-ID: <187147.rc950698950@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc949659469@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc949659469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r950698950
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,82 @@
> [...]
> +    enable = mkOption {
> +      type = types.bool;
> +      example = true;
> +      default = false;
> +      description = mdDoc ''
> +        Start the HTTP LanguageTool server.
> +      '';
> +    };

should this be
```
enable = mkEnableOption (mdDoc "the LanguageTool server");
```
?
