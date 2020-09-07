From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/xmonad: give users some build and runtime control
Date: Mon, 07 Sep 2020 17:53:55 +0000
Message-ID: <97381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97381
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change

Make the `xmonad` module more configurable. Give users some build and runtime control.
Concretely this will add two options:
* `xmonadCliArgs` for passing command line arguments to the final `xmonad` binary  
* `ghcArgs` for passing command line arguments to the `ghc` invocation when compiling

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97381
base-commit: 1ee68120ce00a6c92b2b0d39874fd33bbb575f74
