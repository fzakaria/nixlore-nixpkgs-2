From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Tree-sitter: rewrite update script partially in python
Date: Sat, 10 Sep 2022 16:06:21 +0000
Message-ID: <190083.c1242760028@nixpkgs.nixlore.dev>
In-Reply-To: <190083@nixpkgs.nixlore.dev>
References: <190083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190083#issuecomment-1242760028
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO the current change does NOT simplify things but adding more complexity.

yes of course, that’s the whole idea behind incremental refactoring. First the complexity increases, then it shrinks.

> and actually-two-lines-of-python `atomically-write`.

I’d like to switch to a two lines python implementation, but first all uses have to move to the python script.



> BTW: The style config [pkgs/development/tools/parsing/tree-sitter/mypy.ini](https://github.com/NixOS/nixpkgs/pull/190083/files#diff-7225638ac7db2fab0adabb3f558c29beeb0037aedfbeed0924d520989a217e43) should not be included in tree.

Why is that?
