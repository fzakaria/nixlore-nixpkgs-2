From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: Enable xinput2 on version 29 and newer
Date: Sat, 03 Sep 2022 03:04:23 +0000
Message-ID: <187968.c1236034185@nixpkgs.nixlore.dev>
In-Reply-To: <187968@nixpkgs.nixlore.dev>
References: <187968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187968#issuecomment-1236034185
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be "no toolkit"?
> A pure X11 implementation? Or the dreadful emacs-nox?

No toolkit would be pure X11. Of course our default Emacs derivation should work in graphical environments.

I have tried using both as a daily driver in recent weeks and it seems to me that lucid would be the better choice as I noticed some strange jaggedness around fonts in the pure X11 variants.

I think it's also worthwhile to note that I'm using EXWM and no menu bars, and for me it's been strictly an improvement to switch to Lucid.
There are less subtle bugs and it generally feels snappier.

If you use menu bars you would notice that it looks more dated with Lucid and Emacs won't obey theming (I think?).
Apart from that I don't know of anything that would be worse by switching.

Switching toolkit should help users who run Emacs in daemon mode that have encountered stability issues too.
