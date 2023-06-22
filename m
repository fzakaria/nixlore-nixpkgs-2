From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Thu, 22 Jun 2023 09:41:31 +0000
Message-ID: <132352.c1602330115@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1602330115
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from https://github.com/NixOS/nixpkgs/pull/238991#issue-1767637334
> This is so dirty...

oof ok. I think longer term, exporing your second proposal of re-using the 64bit build's build directory could be well worth it.

Originally, I created `builder-wow.sh` as a straight port for https://wiki.winehq.org/Building_Wine#Shared_WoW64 but that's been a few years back and may have been updated / superseded, so it may be worth revisiting that at some point
