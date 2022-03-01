From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.6.0 -> 0.7.0
Date: Tue, 01 Mar 2022 00:27:25 +0000
Message-ID: <162278.c1054848077@nixpkgs.nixlore.dev>
In-Reply-To: <162278@nixpkgs.nixlore.dev>
References: <162278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162278#issuecomment-1054848077
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ nix-build -A alejandra -A pkgsStatic.alejandra -A pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra -A pkgsCross.gnu32.pkgsStatic.alejandra -A pkgsCross.raspberryPi.pkgsStatic.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/s9294kpiyna4grv0qmjhsyyr7b0sf860-alejandra-0.7.0
/nix/store/lfvphi6zp72jlkhxac7l37vnhvvh98hc-alejandra-static-x86_64-unknown-linux-musl-0.7.0
/nix/store/wv27l4qy7wi3h59p0rlqp8abqzsmz99z-alejandra-static-aarch64-unknown-linux-musl-0.7.0
/nix/store/2xr3mdycjjzsik4flpfw2rqzx03l9s6f-alejandra-static-armv7l-unknown-linux-musleabihf-0.7.0
/nix/store/kki92zpxb42h6zz6xklvpbwd70jwq207-alejandra-static-i686-unknown-linux-musl-0.7.0
/nix/store/5hwf9c65wyzclnn8xq236zb7w1x9ivl2-alejandra-static-armv6l-unknown-linux-musleabihf-0.7.0
/nix/store/2351qcy4icxflq191qnrzpi1daf453ly-vscode-extension-kamadorueda-alejandra-1.0.0
