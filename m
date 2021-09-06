From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeimage: support cross-compilation
Date: Mon, 06 Sep 2021 12:20:57 +0000
Message-ID: <136870.c913605736@nixpkgs.nixlore.dev>
In-Reply-To: <136870@nixpkgs.nixlore.dev>
References: <136870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136870#issuecomment-913605736
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imv does not cross-compile, since some dependencies don't cross-compile properly yet (to name a few):

- netsurf-libnsgif
- llvm12
- librsvg

But things are slowly coming together, giving us the ability to check how well these binaries work. For now, getting everything to compile is first priority for me.
