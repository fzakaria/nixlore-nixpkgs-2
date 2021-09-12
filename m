From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `jq.out` is empty
Date: Sun, 12 Sep 2021 23:57:27 +0000
Message-ID: <137594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137594
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgs.jq` has 6 outputs, the main of whose (`.out`) produces an empty directory

### Steps To Reproduce
`nix-build -E '(import <nixpkgs> {}).jq.all'`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137594
