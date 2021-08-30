From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Mon, 30 Aug 2021 17:08:49 +0000
Message-ID: <135601.rc698659267@nixpkgs.nixlore.dev>
In-Reply-To: <135601.rc698036078@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.rc698036078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r698659267
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -0,0 +1,109 @@
> [...]
> +        defaultText = "pkgs.code-server";
> +        description = "Which code-server derivation to use";
> +        type = types.package;
> +      };
> +
> +      packages = mkOption {
> +        default = [ ];
> +        defaultText = "[]";

Sorry, misunderstanding. This option is **definitely** needed. The `defaultText` isn't. :smile:
