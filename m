From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: add useDane config option
Date: Fri, 31 Jul 2020 11:26:04 +0000
Message-ID: <94270.rc463555725@nixpkgs.nixlore.dev>
In-Reply-To: <94270.rc463402679@nixpkgs.nixlore.dev>
References: <94270@nixpkgs.nixlore.dev> <94270.rc463402679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94270#discussion_r463555725
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -508,6 +510,14 @@ in
>          '';
>        };
>  
> +      useDane = mkOption {

The default value could be computed based on `tlsTrustedAuthorities` and `sslCert`.
