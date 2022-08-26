From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] make-bootstrap-tools.nix: bootstrapTools: cleanup, comment
Date: Fri, 26 Aug 2022 00:04:53 +0000
Message-ID: <188337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188337
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @Ericson2314 @vcunat

###### Description of changes

This PR arose while investigating [an issue that @vcunat noticed](https://github.com/NixOS/nixpkgs/pull/185284#issuecomment-1227059557).

These two commits:

1. clean up the `bootstrapTools` expression in `make-bootstrap-tools.nix` to improve its readability
1. add a comment explaining what the expression does (*unpack* the tools, using the tools' own `busybox` -- not obvious!)

This PR should cause zero rebuilds.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188337
base-commit: f6c433d5a61bb05c675562a1988d0a8177f3f9a1
