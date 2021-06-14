From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iosevka-nerdfont: init at 2.1.0
Date: Mon, 14 Jun 2021 19:20:45 +0000
Message-ID: <126871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126871
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to have this font in the repo because I really like the Iosevka font but it doesn't look right with the [powerlevel10k](https://github.com/romkatv/powerlevel10k) prompt. Icons are missing the Nerd font version should fix this.

###### Things done

- [x] Failed to successfully test with `nix-build -A <package>` but the `default.nix` has the same structure as `pkgs.meslo-lg-nf`, which I managed to install via my system configuration. `pkgs.meslo-lg-nf` failed too when trying `nix-build -A <package>` locally on my fork **so I think it is fine and this is a local problem.**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126871
base-commit: 821b34edaf9911481ad4dd5de6bea43739f578be
