From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Thu, 19 Jan 2023 21:16:31 +0000
Message-ID: <206099.rc1081871984@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1071663561@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1071663561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1081871984
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.goeland;
> +  tomlFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.goeland = {

https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/assertions.section.md

Let me know if you need any clarification.
