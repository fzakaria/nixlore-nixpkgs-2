From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel 3 broken after gcc10 -> gcc11
Date: Fri, 22 Apr 2022 00:46:12 +0000
Message-ID: <169659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169659
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`bazel` (3.7) [has been broken](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2Fkzxxq07wnv60xxvl7i1w84sj4sbd9ylc-bazel-3.7.2.drv/log?via-job=29090f9d-42ec-4493-bd3a-160437ddafd2) on master for a few days now, even reached nixpkgs-unstable. I'm running into this because it's a dependency for tensorflow-probabilty. It's probably needs some cxx standard flag



### Steps to reproduce

- `nix build -L github:NixOS/nixpkgs/nixpkgs-unstable#bazel`
- `nix build -L github:NixOS/nixpkgs/master#bazel`

@NixOS/bazel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169659
