From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.05] lmdb: don't attempt the .so if static, as it would fail
Date: Fri, 29 Sep 2023 11:37:22 +0000
Message-ID: <258019.c1740748814@nixpkgs.nixlore.dev>
In-Reply-To: <258019@nixpkgs.nixlore.dev>
References: <258019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258019#issuecomment-1740748814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is perfectly safe for 23.05.  `pkgsStatic.lmdb` builds for me.
