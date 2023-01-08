From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wkhtmltopdf is using deprecated qtwebkit
Date: Sun, 08 Jan 2023 11:59:18 +0000
Message-ID: <209680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209680
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`wkhtmltopdf` is using a deprecated versioin of `qtwebkit`. `qtwebkit` also has to be compiled on the users PC which takes a while.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `wkhtmltopdf` to `environment.systemPackages`
2. rebuild Nixos

### Expected behavior
`wkhtmltopdf` doesn't use `qtwebkit` but only the needed libraries.

Please see https://github.com/NixOS/nixpkgs/issues/53079 and https://github.com/NixOS/nixpkgs/issues/208707#issuecomment-1374802438

### Notify maintainers
@jb55

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209680
