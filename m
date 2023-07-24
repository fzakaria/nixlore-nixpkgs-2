From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: go-modules -> goModules
Date: Mon, 24 Jul 2023 06:40:34 +0000
Message-ID: <242905.c1647304602@nixpkgs.nixlore.dev>
In-Reply-To: <242905@nixpkgs.nixlore.dev>
References: <242905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242905#issuecomment-1647304602
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need to add snippets like this
```nix
   broken = true; # vendor isn't reproducible with go > X.XX: nix-build -A $name.goModules --check
```
But it can wait.
Many of the replacements in this PR were in those kinds of comments.

go vendoring is buggy :(
