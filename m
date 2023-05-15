From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "clisp: remove broken status on Darwin"
Date: Mon, 15 May 2023 23:17:03 +0000
Message-ID: <232109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232109
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `clisp` does not build *on Hydra*. Of course it was all too easy. Reverting in a rush before 23.05.

Log: https://hydra.nixos.org/build/220107513/nixlog/3/tail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232109
base-commit: d0e8ef86c92fe2fdb80fd995d96fe1aa83513bb7
