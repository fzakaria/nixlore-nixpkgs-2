From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.3.0 -> 0.3.1
Date: Mon, 21 Feb 2022 00:21:55 +0000
Message-ID: <161134.c1046357894@nixpkgs.nixlore.dev>
In-Reply-To: <161134@nixpkgs.nixlore.dev>
References: <161134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161134#issuecomment-1046357894
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 nix-build -A alejandra -A pkgsStatic.alejandra -A pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra -A pkgsCross.gnu32.pkgsStatic.alejandra -A pkgsCross.raspberryPi.pkgsStatic.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/h26bdvh1zchvyk76cyv5c9vnrhmm06iv-alejandra-0.3.1
/nix/store/v80rnpabbyli1ndd56c5xmimkmngpbla-alejandra-static-x86_64-unknown-linux-musl-0.3.1
/nix/store/b5mkxgddv90g5h2q8sd4di8aidvk73nb-alejandra-static-aarch64-unknown-linux-musl-0.3.1
/nix/store/n0nb0gq0mf0fbsmz6mq83hwn51l2yd96-alejandra-static-armv7l-unknown-linux-musleabihf-0.3.1
/nix/store/spss7jq2k4ss4xwg0vck15c6ilcmxq49-alejandra-static-i686-unknown-linux-musl-0.3.1
/nix/store/vk9k5d80gynpsm9js0jvmgvgf6crjsbk-alejandra-static-armv6l-unknown-linux-musleabihf-0.3.1
/nix/store/y1sq2j12i8bijgk6x5vkdzd689r7966s-vscode-extension-kamadorueda-alejandra-1.0.0
