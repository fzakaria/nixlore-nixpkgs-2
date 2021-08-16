From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Mon, 16 Aug 2021 15:41:25 +0000
Message-ID: <134252.rc689648905@nixpkgs.nixlore.dev>
In-Reply-To: <134252.patch.0ffa838a2e98@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.patch.0ffa838a2e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r689648905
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

There is only one option for this package, so why add this option?
