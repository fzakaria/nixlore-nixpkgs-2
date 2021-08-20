From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Allow any or no protocol
Date: Fri, 20 Aug 2021 06:36:50 +0000
Message-ID: <134782.rc692702227@nixpkgs.nixlore.dev>
In-Reply-To: <134782.rc692183581@nixpkgs.nixlore.dev>
References: <134782@nixpkgs.nixlore.dev> <134782.rc692183581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134782#discussion_r692702227
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -467,10 +467,6 @@ in
>      ];
>  
>      assertions = [
> -      {

Yes, we run local dovecot on those servers just for SASL authentication.
