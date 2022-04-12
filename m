From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghcjs: fix build with aeson 2.0
Date: Tue, 12 Apr 2022 10:02:43 +0000
Message-ID: <168195.c1096486406@nixpkgs.nixlore.dev>
In-Reply-To: <168195@nixpkgs.nixlore.dev>
References: <168195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168195#issuecomment-1096486406
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the webdriver changes breaks the compilation with aeson <2.0

Indeed, that is why I've only applied it to the bootstrap `ghcjs` package set for now.
