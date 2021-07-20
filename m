From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 20 Jul 2021 08:30:10 +0000
Message-ID: <129506.c883205795@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-883205795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is hard.  Rebuilds take time.  And for example the alsa problem was mentioned _here_ only four days ago.

More power in the build farm would help to speed things up.  Also more people participating on stabilization, i.e. looking through [regressions](https://hydra.nixos.org/eval/1687481?compare=trunk) and choosing what to do about them.  Ideas about the process are welcome, too.

There's precedent in treating critical security fixes specially, but those are cases where people don't have an option to just wait on an older commit version.  (We also have stable release for people who mind breakages.)
