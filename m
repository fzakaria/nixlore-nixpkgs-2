From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: isso: update to 0.13.0
Date: Mon, 13 Jun 2022 14:47:23 +0000
Message-ID: <177529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177529
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isso [just got a release](https://github.com/posativ/isso/releases/tag/0.13.0), and I maintain the isso package.

In 21f0b451550d7880384899fc118816d8d2815560 though the package got modified to build javascript files too, and I have no idea how to update that part. It seems to be node2nix + some custom glue code. Is there a way to update that in a single command? `node2nix` just overwrites the package.

cc @asbachb

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177529
