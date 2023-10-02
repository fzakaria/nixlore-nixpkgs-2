From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong default Transmission directory causes service fail to start
Date: Mon, 02 Oct 2023 18:52:33 +0000
Message-ID: <258636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258636
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/3c4a65f323dd8c6ec34b1c1a63eb968b0ee4fb67/nixos/modules/services/torrent/transmission.nix#L339

Default Transmission watch directory is `watchdir` without a hyphen.

When setting `watch-dir-enabled = true;` without the existence of directory `watch-dir`, then Transmission fails on first start.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258636
