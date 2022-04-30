From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Sat, 30 Apr 2022 11:40:50 +0000
Message-ID: <170856.c1113973199@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1113973199
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I had to guess I'd think the culprit is `3312352596a xorg.xorgserver: 1.20.13 -> 21.1.3`. I'm installing a fresh build on my machine so will test with that commit reverted

I have tested this on my machine and yes, X starts just fine after reverting only 3312352596a.
