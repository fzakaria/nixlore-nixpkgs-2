From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: fix updateScript 5th attempt
Date: Wed, 20 Oct 2021 18:41:30 +0000
Message-ID: <142395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142395
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: fix updateScript 5th attempt

https://r.ryantm.com/log/updatescript/k3s/2021-10-20.log

On error:
`nix eval -f . --raw pkgs.k3s.drvAttrs.outputHash`

The last K3s's mkDerivation doesn't have src field. Seems the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142395
base-commit: 2921a9a7d3679bfd658118bd1640940646d375af
