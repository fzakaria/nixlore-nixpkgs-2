From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/check-meta: fix support for `NIXPKGS_ALLOW_NONSOURCE=1`
Date: Wed, 28 Sep 2022 22:21:47 +0000
Message-ID: <193415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193415
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Looks like we got it wrong in #177549. This restores support for `NIXPKGS_ALLOW_NONSOURCE=1` when you've got `allowNonSource` set `false`, while being a clearer expression (I think).

Checked it still supports `NIXPKGS_ALLOW_NONSOURCE=0` when you've got `allowNonSource` set `true`

cc @dotlambda 

###### Things done

- Tested on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193415
base-commit: 88a2353643ab4374d5b9ea238a7c658878abace8
