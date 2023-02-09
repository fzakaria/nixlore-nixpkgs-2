From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.flax` was broken by fe0048c7f8
Date: Thu, 09 Feb 2023 18:23:29 +0000
Message-ID: <215556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215556
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
@mweinelt your commit https://github.com/NixOS/nixpkgs/commit/fe0048c7f8d869993b486b243dec94204bcf0c08 broke `python3Packages.flax` due to https://github.com/google/flax/issues/2707. Please test your changes with `nixpkgs-review` or at least `nix-build` before committing them to master.

Can you please issue a fix by reverting your change and downgrading to 0.6.2? There is not currently a fix available upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215556
