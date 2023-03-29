From: "the-mikedavis" <the-mikedavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helix: unable to fetch / build custom tree-sitter grammars
Date: Wed, 29 Mar 2023 14:07:24 +0000
Message-ID: <223732.c1488691252@nixpkgs.nixlore.dev>
In-Reply-To: <223732@nixpkgs.nixlore.dev>
References: <223732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223732#issuecomment-1488691252
X-GitHub-Login: the-mikedavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Helix issue rather than Nix or nixpkgs and it was covered by https://github.com/helix-editor/helix/issues/3346. It's also relevant for other package managers since they usually install the runtime directory under `/opt` or `/etc` or somewhere that needs superuser rights to modify.

It's been fixed on master: https://github.com/helix-editor/helix/pull/5411
