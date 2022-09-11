From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.certbot-dns-inwx: init at 2.1.3
Date: Sun, 11 Sep 2022 08:55:55 +0000
Message-ID: <190677.c1242920262@nixpkgs.nixlore.dev>
In-Reply-To: <190677@nixpkgs.nixlore.dev>
References: <190677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190677#issuecomment-1242920262
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand why anyone would want to use certbot when we have a proper nixos module for ACME backed by lego, that also supports INWX, See https://go-acme.github.io/lego/dns/inwx/.

Thanks for the hint. That's something I missed, good to know. Nevertheless `certbot` is still actively maintained and it would be nice to support it too (thinking about enhancing the wiki article further and maybe also add a module for it).
