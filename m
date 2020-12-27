From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] XMonad: configured recompile
Date: Sun, 27 Dec 2020 14:26:22 +0000
Message-ID: <107696.c751473780@nixpkgs.nixlore.dev>
In-Reply-To: <107696@nixpkgs.nixlore.dev>
References: <107696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107696#issuecomment-751473780
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if I have a xmonad config specified, have a binding for `restart "xmonad" True` and I then rebuild my system. Will pressing the recompile button bring me to the xmonad before the rebuild or the one after the rebuild?

@Lassulus Pressing the key (triggering `restart "xmonad" True`) will bring you to the xmonad after the rebuild.
