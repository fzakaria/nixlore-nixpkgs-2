From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] [staging-next] Fix meson builds
Date: Sat, 22 Jan 2022 18:45:45 +0000
Message-ID: <156192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156192
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update to meson 0.60 made some warnings become errors. This fixes all the meson build errors I could find in https://hydra.nixos.org/eval/1739607?filter=x86_64-linux&compare=1739453&full=#tabs-now-fail (except `urbit` which is nontrivial and needs an update anyway).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/156192
base-commit: 429249f120a4d1a78d47985bb32372917a7a90b6
