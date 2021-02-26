From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QMK tools update
Date: Fri, 26 Feb 2021 01:48:17 +0000
Message-ID: <109639.c786352628@nixpkgs.nixlore.dev>
In-Reply-To: <109639@nixpkgs.nixlore.dev>
References: <109639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109639#issuecomment-786352628
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 but in a certain sense QMK Firmware source is a "dependency" for QMK CLI. If someone merely downloads QMK CLI and successfully clones it (and this cloning requires git), the source code still requires GCC and all related paraphernalia.

If I remember it correctly, the QMK CLI can work with a local QMK Firmware tree, obviating the qmk clone stuff. 
This way, it would be interesting if the QMK Firmware expression merely downloads the pure source code. This way, a convenient script could copy the `/nix/store/${hash}-qmk-firmware` to the current directory.
