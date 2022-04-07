From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update ghcHEAD
Date: Thu, 07 Apr 2022 13:31:47 +0000
Message-ID: <167710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167710
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghcHEAD` currently [fails to build](https://hydra.nixos.org/build/172208112) and should be updated to include `-fcompact-unwind` support (https://github.com/NixOS/nixpkgs/pull/166571#issuecomment-1087411055). This seems to require adjusting `jailbreak-cabal` for recent changes in `Cabal`.

cc fyi @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167710
