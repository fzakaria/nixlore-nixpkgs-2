From: "buffet" <buffet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-analyzer: requires cargo in path to work properly
Date: Sun, 13 Sep 2020 18:03:58 +0000
Message-ID: <97926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97926
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Rust analyzer needs cargo to work properly, otherwise it says "Rust Analyzer is loading..." infinitely

**To Reproduce**
Steps to reproduce the behavior:
1. install rust-analyzer
2. make sure cargo isn't in your path
3. try to use it

**Expected behavior**
A clear and concise description of what you expected to happen.

It should just work.

**Notify maintainers**

@oxalica

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/store/96pn32ivdpxaz8d8cq765jhllvb334xl-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rust-analyzer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97926
