From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Allow any or no protocol
Date: Thu, 19 Aug 2021 14:49:20 +0000
Message-ID: <134782.rc692183581@nixpkgs.nixlore.dev>
In-Reply-To: <134782.patch.10933c5ccfaf@nixpkgs.nixlore.dev>
References: <134782@nixpkgs.nixlore.dev> <134782.patch.10933c5ccfaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134782#discussion_r692183581
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -467,10 +467,6 @@ in
>      ];
>  
>      assertions = [
> -      {

Maybe we could reword this and turn it into a warning instead? It does seem reasonable for most use-cases, doesn't it?

Side-note: Digging through the history, this assertion has been in there forever™ (before 5c1f8cbc70cd5e6867ef6a2a06d27a40daa07010)
