From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: treewide: unify `export HOME=<writable_dir>`
Date: Sun, 17 Jul 2022 21:11:25 +0000
Message-ID: <181428.c1186607924@nixpkgs.nixlore.dev>
In-Reply-To: <181428@nixpkgs.nixlore.dev>
References: <181428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181428#issuecomment-1186607924
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A function `setupHome` as part of stdenv that packages can just call could do the trick?

We should avoid expanding stdenv and instead use hooks
