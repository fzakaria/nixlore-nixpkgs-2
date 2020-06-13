From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Sat, 13 Jun 2020 10:32:42 +0000
Message-ID: <90115.rc439728646@nixpkgs.nixlore.dev>
In-Reply-To: <90115.rc439355987@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.rc439355987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r439728646
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -466,16 +466,17 @@ in
>          ";
>        };
>  
> -      sslCert = mkOption {
> +      tlsTrustedAuthorities = mkOption {

Updated the description.
