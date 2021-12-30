From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elementary web does not render websites
Date: Thu, 30 Dec 2021 02:50:16 +0000
Message-ID: <152612.c1002849753@nixpkgs.nixlore.dev>
In-Reply-To: <152612@nixpkgs.nixlore.dev>
References: <152612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152612#issuecomment-1002849753
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround does work, so it seem to be related.

Tested with: `env WEBKIT_DISABLE_COMPOSITING_MODE=1 epiphany --new-window`

I'm using an Nvidia GTX 1050 Ti right now.
