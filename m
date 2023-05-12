From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nitter: update module options
Date: Fri, 12 May 2023 18:49:42 +0000
Message-ID: <226116.rc1192700033@nixpkgs.nixlore.dev>
In-Reply-To: <226116.rc1192626079@nixpkgs.nixlore.dev>
References: <226116@nixpkgs.nixlore.dev> <226116.rc1192626079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226116#discussion_r1192700033
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nitter.nix b/nixos/modules/services/misc/nitter.nix
> @@ -155,6 +160,30 @@ in
>            description = lib.mdDoc "Use base64 encoding for proxied media URLs.";
>          };
>  
> +        enableRSS = mkOption {

Should I also change the following similar entries?
