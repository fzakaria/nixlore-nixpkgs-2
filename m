From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Uniform vscode-extensions naming convention
Date: Fri, 23 Jul 2021 15:19:52 +0000
Message-ID: <131246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131246
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
According to https://github.com/NixOS/nixpkgs/pull/127174#discussion_r653221472, we are trying to uniformize the case on `vscode-extensions`. However there are extensions that do not have all small-case characters. 

Should I open a PR changing it and documenting as a breaking change?

### Steps To Reproduce
https://github.com/NixOS/nixpkgs/blob/5a3bffb7058af8aa89c9c3292e7e25a573739268/pkgs/misc/vscode-extensions/default.nix#L146

https://github.com/NixOS/nixpkgs/blob/5a3bffb7058af8aa89c9c3292e7e25a573739268/pkgs/misc/vscode-extensions/default.nix#L218

https://github.com/NixOS/nixpkgs/blob/5a3bffb7058af8aa89c9c3292e7e25a573739268/pkgs/misc/vscode-extensions/default.nix#L565

### Expected behavior
Extensions having all small-case characters.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131246
