From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinygo does not contain files from gen-device
Date: Thu, 06 Aug 2020 14:34:55 +0000
Message-ID: <94793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94793
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The files generated in the build-process from files in git submodules are not included.

**To Reproduce**
Steps to reproduce the behavior:
```
$ nix run nixos.go_1_13 nixos.tinygo -c tinygo build -target=microbit -o test
error: no buildable Go source files in /nix/store/kqwyw27rxyr876g7hc2fzdc0dhbps45b-tinygo-0.11.0/share/tinygo/src/device/nrf
```

**Expected behavior**
The files should not be reported as missing.


**Notify maintainers**
@Chiiruno

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94793
