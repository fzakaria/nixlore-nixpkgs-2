From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kaufkauflist:_2.2.0_=E2=86=92_3.0.0?=
Date: Sun, 01 Oct 2023 18:02:17 +0000
Message-ID: <258420.r1651940811@nixpkgs.nixlore.dev>
In-Reply-To: <258420@nixpkgs.nixlore.dev>
References: <258420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258420#pullrequestreview-1651940811
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update script should support Gitea now. See: https://github.com/Mic92/nix-update/pull/134
- Remove `buildPackages` and replace `buildPackages.buildGoModule` / `buildPackages.esbuild` with the ones already in the attribute set
