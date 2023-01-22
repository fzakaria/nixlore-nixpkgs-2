From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reflect musl/glibc correctly in `meta.platforms` for binary GHCs
Date: Sun, 22 Jan 2023 12:15:44 +0000
Message-ID: <212098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212098
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to leverage #195294 (which allows adding proper `lib.platforms` to the `meta.platforms` list to my understanding) in order to get rid of the following HACK:

https://github.com/NixOS/nixpkgs/blob/0c9c29cfdb67a63f84dbbd291a11830f1521c5a0/pkgs/development/compilers/ghc/9.2.4-binary.nix#L423-L433

cc @amjoseph-nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212098
