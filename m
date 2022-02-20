From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 20 Feb 2022 00:58:34 +0000
Message-ID: <160972.c1046134811@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1046134811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed an additional patch onto this branch that should make it easier to understand sway's awkward configuration option naming scheme.  Hopefully it is more understandable.

I also removed the `-Ddefault-wallpaper=false`; that is part of a separate (not yet submitted) patch to break the `sway->swaybg` dependency.  Sorry about that.

Let me know if I should rebase this branch into a single commit.  I use git a lot but hardly use github's workflow at all; I'm not familiar with the submission conventions.
