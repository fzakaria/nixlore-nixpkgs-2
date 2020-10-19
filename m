From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs config (e.g. allowUnfree) when using `nix profile`
Date: Mon, 19 Oct 2020 22:39:58 +0000
Message-ID: <101101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101101
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the new flakes interface, e.g. `nix profile`, the nixpkgs configuration in `~/.config/nixpkgs/config.nix` is ignored due to hermetic evaluation, so, e.g. it is not clear to me how to install unfree packages now. When I try to install a new package, the error is not helpful as it suggests using this file.

I think, this error needs to be updated to detect (?) that the evaluation is hermetic and recommend some other solution which will work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101101
