From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nitter: update module options
Date: Sun, 14 May 2023 11:48:23 +0000
Message-ID: <226116.rc1193131943@nixpkgs.nixlore.dev>
In-Reply-To: <226116.patch.1ab4e66b7918@nixpkgs.nixlore.dev>
References: <226116@nixpkgs.nixlore.dev> <226116.patch.1ab4e66b7918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226116#discussion_r1193131943
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -155,6 +160,22 @@ in
>            description = lib.mdDoc "Use base64 encoding for proxied media URLs.";
>          };
>  
> +        enableRSS = mkEnableOption (lib.mdDoc "Set this to false to disable RSS feeds.");
> +
> +        enableDebug = mkEnableOption (lib.mdDoc "Enable request logs and debug endpoints.");

`mkEnableOption` makes it so the message is prefixed with `Whether to enable [...]` and adds a period.

So this would read `Whether to enable Enable requestlogs and debug endpoints..` (notice the two periods) for example.
