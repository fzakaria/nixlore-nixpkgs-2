From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] buildGo{Module,Package} packages: remove enableParallelBuilding = true
Date: Mon, 17 Aug 2020 02:30:08 +0000
Message-ID: <95639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95639
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableParallelBuilding` defaults to true.

https://github.com/NixOS/nixpkgs/blob/725c15436910c1f1c52fa79aa2816453b1b9b6ed/pkgs/development/go-modules/generic/default.nix#L29-L30

https://github.com/NixOS/nixpkgs/blob/725c15436910c1f1c52fa79aa2816453b1b9b6ed/pkgs/development/go-packages/generic/default.nix#L10-L11

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95639
base-commit: 725c15436910c1f1c52fa79aa2816453b1b9b6ed
