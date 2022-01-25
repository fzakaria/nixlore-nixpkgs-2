From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use a different Go version on buildGoModule
Date: Tue, 25 Jan 2022 02:42:07 +0000
Message-ID: <156650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156650
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to use a different version of Go on the `buildGoModule` function. Currently it's only possible to use the `pkgs.go` version and not the `go_1_17` needed for some projects.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `buildGoModule`
2. Try to use a different version of Go

### Expected behavior
Being able to use a different Go version.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I wanted to package [blocky](https://github.com/0xERR0R/blocky) but I need Go 1.17 or superior.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156650
