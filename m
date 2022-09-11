From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.certbot-dns-inwx: init at 2.1.3
Date: Sun, 11 Sep 2022 01:59:14 +0000
Message-ID: <190677.c1242844958@nixpkgs.nixlore.dev>
In-Reply-To: <190677@nixpkgs.nixlore.dev>
References: <190677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190677#issuecomment-1242844958
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand why anyone would want to use certbot when we have a proper nixos module for ACME backed by lego, that also supports INWX, See https://go-acme.github.io/lego/dns/inwx/.
