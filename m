From: "stackshadow" <stackshadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 15:53:46 +0000
Message-ID: <135601.rc698606325@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698035737@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698035737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698606325
X-GitHub-Login: stackshadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +        type = types.str;
> +      };
> +
> +      auth = mkOption {
> +        default = "password";
> +        defaultText = "Use password";
> +        description = "The type of authentication to use. [password, none]";
> +        type = types.str;

Oh cool, i was not aware of the enum-type, thanks :+1:
