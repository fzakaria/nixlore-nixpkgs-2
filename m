From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: remove unnecessary cfg file indirection to fix test
Date: Tue, 08 Nov 2022 11:44:57 +0000
Message-ID: <200108.c1307078708@nixpkgs.nixlore.dev>
In-Reply-To: <200108@nixpkgs.nixlore.dev>
References: <200108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200108#issuecomment-1307078708
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rss2email used to require a mutable config file in order to execute properly, so the config file needed to be outside the store at the time.

Ah, your upstream issue has been resolved, and it is part of rss2email 3.14: https://github.com/rss2email/rss2email/issues/110

> Did you manually check that everything still works fine with this change?

Yes, the NixOS test here in nixpkgs still works fine, and I also tested it with my private rss2email setup.
