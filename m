From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: make big-parallel
Date: Tue, 24 Aug 2021 06:40:44 +0000
Message-ID: <135483.c904365895@nixpkgs.nixlore.dev>
In-Reply-To: <135483@nixpkgs.nixlore.dev>
References: <135483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135483#issuecomment-904365895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I thought there was a bug in ghc that made it take a long time to compile when building on a machine with a lot of cores.

I tested `--cores 32` and 16 (discussed on matrix -dev), and both were 48&ndash;49 minutes on an idle machine (relatively old and not highly clocked).
