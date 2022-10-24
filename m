From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmctl: set passthru.updateScript option
Date: Mon, 24 Oct 2022 15:08:46 +0000
Message-ID: <197578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197578
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set passthru.updateScript option to point to `update.sh`. This should correctly now update cmctl automatically.

/assign @superherointj

See https://github.com/NixOS/nixpkgs/pull/184978#issuecomment-1286336497

PR correctly points the `pasthru.updateScript` to `update.sh` for automatic updates on [cert-manager](https://github.com/cert-manager/cert-manager) releases.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197578
base-commit: 4a177de7f287d10dd889063b86bc9c54d3029606
