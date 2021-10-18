From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nim: use newer bootstrap repository for aarch64-darwin support
Date: Mon, 18 Oct 2021 13:53:37 +0000
Message-ID: <142088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142088
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The old "csources" repo has been archived a while ago and a newer
csources_v1 repo has been published. The main advantage is that we now
have support for newer platorms (such as Apple M1's) and newer nim
versions in the bootstrap.

The new repository doesn't contain release tags thus I pinned it to the
latest revision that has been published.

###### Things done

- Built on platform(s)
  - [x] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142088
base-commit: d353a2c5de1d5b3a65205daaf5703e0d1e36f84f
