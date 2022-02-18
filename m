From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.2.0 -> 0.3.0
Date: Fri, 18 Feb 2022 23:50:51 +0000
Message-ID: <160799.c1045373145@nixpkgs.nixlore.dev>
In-Reply-To: <160799@nixpkgs.nixlore.dev>
References: <160799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160799#issuecomment-1045373145
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A alejandra -A pkgsCross.musl64.alejandra -A pkgsCross.aarch64-multiplatform-musl.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/rid951vwrl9dzd9ii9sfzw292nl51iki-alejandra-0.3.0
/nix/store/nl39zdgx586s2l72j5bab0nq8g2ww8g8-alejandra-x86_64-unknown-linux-musl-0.3.0
/nix/store/6h95x2ys7078fmp5d2wwjjk3r1m7m8dd-alejandra-aarch64-unknown-linux-musl-0.3.0
/nix/store/4cfh2mzgww7b3dwlx1jc0l8iyz765v0d-vscode-extension-kamadorueda-alejandra-1.0.0
