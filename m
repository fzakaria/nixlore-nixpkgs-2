From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install broken by new nix
Date: Fri, 19 Mar 2021 16:04:37 +0000
Message-ID: <116938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116938
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e30d87f22237fe25618136eb9f818ecefaeb02a9/nixos/modules/installer/tools/nixos-install.sh#L128

this line is broken by https://github.com/NixOS/nix/issues/4613#

 `nix flake list-inputs` + `nix flake info` = `nix flake metadata`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116938
