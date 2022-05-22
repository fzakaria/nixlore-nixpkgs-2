From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generateOptparseApplicativeCompletion should do nothing if we are cross-compiling
Date: Sun, 22 May 2022 20:03:18 +0000
Message-ID: <174040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174040
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works by executing the compiled and installed executable – something which won't work if we are cross compiling.

The fact that we are may be tricky to detect without introducing another dependency on `pkgs` in `haskell.lib` – something @Ericson2314 wanted to get rid of.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174040
