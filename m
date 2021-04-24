From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 02:55:32 +0000
Message-ID: <120440.rc619570508@nixpkgs.nixlore.dev>
In-Reply-To: <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619570508
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -43,7 +54,7 @@ in
>        '';
>      };
>  
> -    services.radicale.config = mkOption {
> +    config = mkOption {

Is this still needed? Presumably for the older versions of `radicale`? If so, can set add a comment about when you would use which option and how they are mutually exclusive. Maybe an assertion.
