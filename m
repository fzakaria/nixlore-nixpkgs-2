From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postfix: Replaced config key by recommendation and introduced usage of system trust store
Date: Mon, 15 Jun 2020 21:01:43 +0000
Message-ID: <90115.rc440444868@nixpkgs.nixlore.dev>
In-Reply-To: <90115.rc439355987@nixpkgs.nixlore.dev>
References: <90115@nixpkgs.nixlore.dev> <90115.rc439355987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90115#discussion_r440444868
X-GitHub-Login: nlewo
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

Ok. Let's use `tlsTrustedAuthorities`!
