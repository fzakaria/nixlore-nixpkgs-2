From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_sile:_0.13.3_=E2=86=92_0.14.1?=
Date: Fri, 05 Aug 2022 23:57:46 +0000
Message-ID: <185330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185330
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relatively big release but the build system is mostly the same. The luastd dependency was dropped. Some of the .so library modules moved but autotools should take care of it. Nothing else should affect the Nix build. See [upstream release notes](https://github.com/sile-typesetter/sile/releases/tag/v0.14.0).

Closes #185552

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185330
base-commit: 9cfb5c053b8cfecd56f41d07a1fc141cdf0302ee
