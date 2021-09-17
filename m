From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update nodePackages.vscode-*-languageserver
Date: Fri, 17 Sep 2021 16:41:24 +0000
Message-ID: <138301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138301
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we don't have any up-to-date language server for CSS, HTML nor json. We have the following on nixpkgs:
- nodePackages.vscode-json-languageserver
- nodePackages.vscode-json-languageserver-bin
- nodePackages.vscode-html-languageserver-bin
- nodePackages.vscode-css-languageserver-bin

But those are unmaintained old versions. Unfortunately, Microsoft distributes those as part of vscode, as far as I know, there is no standalone version. I propose to remove the previously mentioned packages and create new ones extracting the source directly from vscode.

As a starting point, anyone interested can use this derivation from my dotfiles:
https://github.com/jlesquembre/dotfiles/blob/16577a7afa17c090eeef6c9b2ce99e1e763bd1ca/overlays/pkgs/vscode-ls/default.nix

I don't plan to work on this any time soon, but I thought it'd be nice to put the information here for other people.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138301
