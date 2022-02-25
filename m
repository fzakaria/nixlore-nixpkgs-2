From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.5.0 -> 0.6.0
Date: Fri, 25 Feb 2022 22:10:40 +0000
Message-ID: <161890.c1051311670@nixpkgs.nixlore.dev>
In-Reply-To: <161890@nixpkgs.nixlore.dev>
References: <161890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161890#issuecomment-1051311670
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A alejandra -A pkgsStatic.alejandra -A pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra -A pkgsCross.gnu32.pkgsStatic.alejandra -A pkgsCross.raspberryPi.pkgsStatic.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/iwx886x5akk7s6hhjb03pkb5irsc67lf-alejandra-0.6.0
/nix/store/6wv0qi7hj9bkaiki04gafd7kbzz0c03k-alejandra-static-x86_64-unknown-linux-musl-0.6.0
/nix/store/2xjhk8ifiln4w5v8y2fyaqaihfx5qwir-alejandra-static-aarch64-unknown-linux-musl-0.6.0
/nix/store/6j6fjflnfal03m37g8qk2hlbi3z5bxw1-alejandra-static-armv7l-unknown-linux-musleabihf-0.6.0
/nix/store/y3lbvgx48r5hck2lr8mxljsmmzh5j6pr-alejandra-static-i686-unknown-linux-musl-0.6.0
/nix/store/gzg6aj9knv3cxzlxan6sfqh5zqrqm14k-alejandra-static-armv6l-unknown-linux-musleabihf-0.6.0
/nix/store/37crrm1sy20n1knd2z3zwwmfqkn0k5aq-vscode-extension-kamadorueda-alejandra-1.0.0
