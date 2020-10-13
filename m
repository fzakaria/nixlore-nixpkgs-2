From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: breeze-icons-5.73.0: hash mismatch
Date: Tue, 13 Oct 2020 17:12:50 +0000
Message-ID: <100429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100429
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
hash mismatch importing path '/nix/store/prs85ry75yzfq4789p3nvx3xzb50i636-breeze-icons-5.73.0';
  wanted: sha256:0vkx0isjvc5l7l8j9byw05y2rvqpr25dr52bx8hd1v3nknljlh9h
  got:    sha256:0y0arwcqhwqdxf3vynjhim69mfg4cmzkbr8a8s463iqy4bpfmpdy
copying path '/nix/store/nfnx4yqr2cmnc0fdba2aixf4a2w4m2p9-hook' to 'local'...
```
https://nix-cache.s3.amazonaws.com/log/5xi3ljg4c1f8jqga0m3pv7wangahg3c0-nixos-ova-21.03pre246445.b13bb2402be-x86_64-linux.drv

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `breeze-icons`
# a list of nixos modules affected by the problem
module:
```
cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100429
