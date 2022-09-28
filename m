From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: Add tree-sitter-gitignore
Date: Wed, 28 Sep 2022 19:37:34 +0000
Message-ID: <192994.c1261382949@nixpkgs.nixlore.dev>
In-Reply-To: <192994@nixpkgs.nixlore.dev>
References: <192994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192994#issuecomment-1261382949
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure whether this is the way...

This is not the way, brother. At least the changes are not to be picked up until the next update.
Things I did when adding `tree-sitter-racket` #193382 :

- `cd pkgs/development/tools/parsing/tree-sitter`
-  add your grammar to `update.nix` as above
- `nix repl '<nixpkgs>'`
- `nix-repl> :b (callPackage ./update.nix {})`  out -> /nix/store/8b344397bkxi0gv1hrf42lcba9rp9yxq-update-all-grammars.sh
-  call  `/nix/store/8b344397bkxi0gv1hrf42lcba9rp9yxq-update-all-grammars.sh`
-  script above should update all grammars as needed

 Hmm, can we add `README.md` to `.../parsing/tree-sitter` with instructions?
