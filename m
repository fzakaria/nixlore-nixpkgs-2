From: "zeta-00" <zeta-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: help packaging the `Eclipse JDT Language Server` with nix, and placing it in nixpkgs:
Date: Fri, 11 Sep 2020 23:11:25 +0000
Message-ID: <97814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97814
X-GitHub-Login: zeta-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello there, i setup emacs with lsp-java, but i'm currently having some trouble getting the `Eclipse JDT Language Server` to install when executing the emacs command: `M-x lsp-install-server`, the command returns: `there are no servers with automatic installation`.

anyways, it would be nice if i could package this java language server with nix in nixpkgs, so i can install it through a nix-channel in my shell.nix environment, i would like to do this, but i'm not a nix expert, so i'm going to need some help and about how long will it take to package this java lsp  with nix and push it to nixpkgs?

if you could help me out with this issue !

here's the related links:

https://github.com/eclipse/eclipse.jdt.ls

https://github.com/emacs-lsp/lsp-java

https://www.reddit.com/r/NixOS/comments/ihwi53/how_to_install_eclipse_jdt_language_server/

https://nixos.org/manual/nixpkgs/stable/#sec-language-java

https://nixos.wiki/wiki/Java

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97814
