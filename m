From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Wed, 27 Sep 2023 23:18:09 +0000
Message-ID: <257692.rc1339326168@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339263401@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339263401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339326168
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.md b/nixos/modules/services/misc/anki-sync-server.md
> @@ -0,0 +1,68 @@
> [...]
> +## Alternatives {#module-services-anki-sync-server-alternatives}
> +
> +The [`ankisyncd` NixOS
> +module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/ankisyncd.nix)
> +provides similar functionality, but using a third-party implementation,
> +[`anki-sync-server-rs`](https://github.com/ankicommunity/anki-sync-server-rs/).
> +According to that project's README, it is "no longer maintained", and not
> +recommended for Anki 2.1.64+.

Ah, I got that impression based on the anki-sync-server-rs README: https://github.com/ankicommunity/anki-sync-server-rs/blob/5280f9f2034b29d77388df497ebcdb7d13cb5c94/README.md

My original motivation is that I couldn't get ankisyncd to work on my machine for some reason.
