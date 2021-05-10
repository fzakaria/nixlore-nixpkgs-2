From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: downgrade qt to 5.12
Date: Mon, 10 May 2021 11:54:05 +0000
Message-ID: <122211.c836603824@nixpkgs.nixlore.dev>
In-Reply-To: <122211@nixpkgs.nixlore.dev>
References: <122211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122211#issuecomment-836603824
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I've tried to cherry-pick those commits, no luck; too much changes in between, those commits alone doesn't help.

The upstream commits you referenced should be merged into their latest release - For instance https://gitlab.com/smart-pattern/valentina/-/blob/v0.7.46/src/libs/vlayout/vlayoutdef.h includes the `QPainterPath`. I'm rather positive you should be able to update the package with qt5.15, the current version in nixpkgs is 0.6.1 from 2 years ago.
