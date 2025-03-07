From: "kevinboulain" <kevinboulain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot utilities not usable from Nix store; must be installed in /etc
Date: Fri, 07 Mar 2025 15:06:15 +0000
Message-ID: <158182.c2706681393@nixpkgs.nixlore.dev>
In-Reply-To: <158182@nixpkgs.nixlore.dev>
References: <158182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158182#issuecomment-2706681393
X-GitHub-Login: kevinboulain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested my rootless setup (see my previous comment) with https://github.com/Izorkin/nixpkgs/commit/4a250f199264900ef77ac1d859909a1f1d96dbbc and Dovecot doesn't fail to start due to a missing `/etc/dovecot/modules` anymore, thanks. I don't have enough context to judge whether your patch makes sense though (`$out/etc/dovecot/modules` vs `/etc/dovecot/modules`), sorry.
