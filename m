From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 1.0.0 -> 1.1.0
Date: Thu, 10 Mar 2022 18:59:01 +0000
Message-ID: <163591.c1064390921@nixpkgs.nixlore.dev>
In-Reply-To: <163591@nixpkgs.nixlore.dev>
References: <163591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163591#issuecomment-1064390921
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[kamadorueda@nixos:/data/nixpkgs]$ nix-build -A alejandra -A pkgsStatic.alejandra -A pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra -A pkgsCross.gnu32.pkgsStatic.alejandra -A pkgsCross.raspberryPi.pkgsStatic.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/apwszi8glb4hybh8vc7s9s0n8843bd31-alejandra-1.1.0
/nix/store/9h7aqv23z3xrgc5jq41hb50s1kl28012-alejandra-static-x86_64-unknown-linux-musl-1.1.0
/nix/store/18ln4vzdj3q8mhqs8dqf62jf87dk2m01-alejandra-static-aarch64-unknown-linux-musl-1.1.0
/nix/store/jhzc1lp4a085c9r79bc1kjpdhv0a4y9q-alejandra-static-armv7l-unknown-linux-musleabihf-1.1.0
/nix/store/f2sp4qs4nq8ni3jyavfn5wnn3wz2zysz-alejandra-static-i686-unknown-linux-musl-1.1.0
/nix/store/8p5iqzmjbj8s6qa3whq2mcj05m7xcqz8-alejandra-static-armv6l-unknown-linux-musleabihf-1.1.0
/nix/store/xbhqyx5w3xwggk0dmg8sh2344c0j08nx-vscode-extension-kamadorueda-alejandra-1.0.0
