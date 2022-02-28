From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 03:51:17 +0000
Message-ID: <162063.rc815563320@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc815554573@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc815554573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r815563320
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -36,15 +33,17 @@ let
>          type = with types; nullOr str;
>          default = null;
>          description = ''
> -          The user account to use for rotation.
> +          The user account to use for rotation. This setting is deprecated, please use

(that being said, if the consensus is to deprecate settings the hard way, it'll definitely make this module a bit simpler and I don't particularly mind for myself. We can easily remove everywhere I've marked deprecated and most of the exceptions I added to generateConfig)
