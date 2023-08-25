From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: support overriding manifests
Date: Fri, 25 Aug 2023 04:00:43 +0000
Message-ID: <251288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251288
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... what happens if a user got their own manifest (say a year from now they're trying to use an older nixpkgs revision for some reproduction purposes, but nvidia had substituted the binaries so the hashes differ from those in the manifests checked in the old nixpkgs) and wants to instantiate a whole new `cudaPackages` from that?  What do they `.override`?

_Originally posted by @SomeoneSerge in https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304393650_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251288
