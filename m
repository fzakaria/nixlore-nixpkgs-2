From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_assimp:_5.1.3_=E2=86=92_5.2.5?=
Date: Sun, 08 Jan 2023 19:59:14 +0000
Message-ID: <209740.c1374914791@nixpkgs.nixlore.dev>
In-Reply-To: <209740@nixpkgs.nixlore.dev>
References: <209740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209740#issuecomment-1374914791
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 209740` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- assimp
- qt6.qt3d (qt6Packages.qt3d)

While this builds, the `assimp` binary is no longer there. The `lib` output is fine, but the `out` output is empty. Is that expected / also the case on Linux?
