From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc cross-compiles from i686 don't support LTO? (efibootmgr fails to cross-compile from i686)
Date: Sun, 31 Oct 2021 11:26:10 +0000
Message-ID: <143901.c955682060@nixpkgs.nixlore.dev>
In-Reply-To: <143901@nixpkgs.nixlore.dev>
References: <143901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143901#issuecomment-955682060
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was reaction to non-cross problems during bootstrapping.  It's well possible that they won't appear when not bootstrapping (e.g. any cross).  Confirming that gcc builds should be enough for the problems from my commit.
