From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] pulseview: fix hang at startup, pin boost >= 1.80
Date: Sat, 23 Sep 2023 22:36:34 +0000
Message-ID: <256967.c1732424232@nixpkgs.nixlore.dev>
In-Reply-To: <256967@nixpkgs.nixlore.dev>
References: <256967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256967#issuecomment-1732424232
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is locale dependent. I get it with `en_DK.UTF-8` and also with `de_DE.UTF-8`, i.e.
```console
$ LANG=en_DK.UTF-8 pulseview
```
The GUI doesn't show up, I need to `kill -9`. I also tried `en_US.UTF-8`, where it starts fine.
