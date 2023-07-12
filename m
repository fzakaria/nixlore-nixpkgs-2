From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buck2: init at unstable-2023-07-11
Date: Wed, 12 Jul 2023 21:09:21 +0000
Message-ID: <243148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243148
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Buck2 team has (rather unexpectedly!) done its first binary prerelease, with an actual version tag; this binary is (still) built with the unstable rust compiler, which blocked #232471 from being merged. But the binary should run fine with a little `patchelf` magic, and, is at least built and deployed directly from GitHub Actions.

This adds binaries for all 4 major Unix platforms and just makes the patchelf hook succeeds. It adds myself as the maintainer, as I already am doing a bunch of work on/with buck2. New updates will happen every 2 weeks; the included `update.sh` script can helpfully dump out the hashes for you.

This should help alleviate #226677; though a source build is of course ideal. That's going to probably be a very far ways off, though. It might explode. Handle with care.

I've only tested this on `x86_64-linux`, so we're going to hand off to borg to try it elsewhere.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243148
base-commit: cd152276e925b3f85cb6c07b55d61c19be9003c0
