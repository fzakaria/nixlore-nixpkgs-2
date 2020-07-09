From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix incorrect upgrade to new `jsonStateLine`
Date: Thu, 09 Jul 2020 00:35:28 +0000
Message-ID: <92520.c655827749@nixpkgs.nixlore.dev>
In-Reply-To: <92520@nixpkgs.nixlore.dev>
References: <92520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92520#issuecomment-655827749
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that grub-install is not run once, but on every deploy now. Could this be related to this change?

@petabyteboy No, it's another issue from #85895; I was accidentally comparing 2 things of completely different type, but of course Perl didn't complain.

Fix in PR #92756, i would appreciate if you could test it.
