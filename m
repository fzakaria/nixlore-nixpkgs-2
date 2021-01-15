From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:31:11 +0000
Message-ID: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the discussion in [#105709](https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-760692114).

This includes new `yosys-ghdl` and `yosys-bluespec` plugins as examples of how to use this infrastructure. Includes a bump to `ghdl` as well, and some minor tweaks to yosys.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109461
base-commit: 8a31d1505fba57c86129df045bedcbc47260382e
