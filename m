From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tree-sitter grammars cannot be built on Mac OS due to differences with `strip`
Date: Mon, 08 Nov 2021 04:16:56 +0000
Message-ID: <144354.c962797379@nixpkgs.nixlore.dev>
In-Reply-To: <144354@nixpkgs.nixlore.dev>
References: <144354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144354#issuecomment-962797379
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also replicate this with `nix-build -A pkgs.tree-sitter.builtGrammars.tree-sitter-c` on macOS 12.0.1.
