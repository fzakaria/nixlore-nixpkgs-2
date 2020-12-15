From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Tue, 15 Dec 2020 10:36:09 +0000
Message-ID: <104658.rc543230281@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r543230281
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -0,0 +1,32 @@
> [...]
> +  {
> +    options = {
> +      i18n.inputMethod.fcitx5 = {
> +        addons = mkOption {
> +          type = with types; listOf package;
> +          default = [];
> +          description = ''
> +            Enabled Fcitx5 addons.

would be nice to add an example
