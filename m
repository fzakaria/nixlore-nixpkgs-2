From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Thu, 19 Jan 2023 23:41:08 +0000
Message-ID: <206099.rc1081979083@nixpkgs.nixlore.dev>
In-Reply-To: <206099.rc1071663561@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.rc1071663561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1081979083
X-GitHub-Login: sweenu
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

Thank you!
Done: https://github.com/NixOS/nixpkgs/pull/206099/files#diff-b130a3abb4626d90fd8792f2a93102b9c99f841b19787b1be01146b57c971ed7R64
I tested one last time that everything works well also.
