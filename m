From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Sat, 23 Apr 2022 10:32:25 +0000
Message-ID: <155851.c1107449214@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1107449214
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are things in current flake implementation that I like and things I'd prefer were different. But to be honest, at this point, I don't believe actual RFC is going to matter. People have started building infrastructure on top of flakes, Nix itself is getting married to its current implementation (nix-command feature) and for better or worse, I do not have a hope of any major changes in flakes going forward.

Unless you are expecting something specific and (relatively) small part of flakes to be put in cement, I don't see a point in waiting for flake RFC.
