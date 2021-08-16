From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Mon, 16 Aug 2021 17:31:38 +0000
Message-ID: <134252.rc689727577@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689648905@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689648905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r689727577
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -39,6 +44,13 @@ in
>      services.nzbget = {
>        enable = mkEnableOption "NZBGet";
>  
> +      package = mkOption {

This is what the new `settings` option in #132722 effectively achieves.
