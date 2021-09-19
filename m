From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sun, 19 Sep 2021 13:53:42 +0000
Message-ID: <133984.c922477700@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-922477700
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some issues building the `gitsrht-dispatcher` package:
```
gitsrht-dispatcher> unpacking sources
gitsrht-dispatcher> unpacking source archive /nix/store/dqi0ps96z9kisqmyzp2k3y0ip6ik8wdw-source
gitsrht-dispatcher> source root is source/gitsrht-dispatch
gitsrht-dispatcher> patching sources
gitsrht-dispatcher> applying patch /nix/store/srfgfamw4sb4jj40r0f2c85882j6qsp2-v3-0003-gitsrht-dispatch-add-support-for-supplementary-gr.patch
gitsrht-dispatcher> can't find file to patch at input line 15
gitsrht-dispatcher> Perhaps you used the wrong -p or --strip option?
gitsrht-dispatcher> The text leading up to this was:
gitsrht-dispatcher> --------------------------
gitsrht-dispatcher> |From fcbec39a406562c29dfcf7eeef6f284da28bc619 Mon Sep 17 00:00:00 2001
gitsrht-dispatcher> |From: Julien Moutinho <julm+srht@sourcephile.fr>
gitsrht-dispatcher> |Date: Fri, 27 Aug 2021 17:42:33 +0200
gitsrht-dispatcher> |Subject: [PATCH git.sr.ht v3 3/3] gitsrht-dispatch: add support for
gitsrht-dispatcher> | supplementary groups
gitsrht-dispatcher> |
gitsrht-dispatcher> |---
gitsrht-dispatcher> | gitsrht-dispatch/main.go | 17 ++++++++++++++---
gitsrht-dispatcher> | 1 file changed, 14 insertions(+), 3 deletions(-)
gitsrht-dispatcher> |
gitsrht-dispatcher> |diff --git a/gitsrht-dispatch/main.go b/gitsrht-dispatch/main.go
gitsrht-dispatcher> |index d7aee14..5f17b75 100644
gitsrht-dispatcher> |--- a/gitsrht-dispatch/main.go
gitsrht-dispatcher> |+++ b/gitsrht-dispatch/main.go
gitsrht-dispatcher> --------------------------
gitsrht-dispatcher> File to patch:
gitsrht-dispatcher> Skip this patch? [y]
gitsrht-dispatcher> Skipping patch.
gitsrht-dispatcher> 3 out of 3 hunks ignored
```
I don't understand where the problem lies. The patch file looks fine to me...
