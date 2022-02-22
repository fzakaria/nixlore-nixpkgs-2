From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.3.1 -> 0.4.0
Date: Tue, 22 Feb 2022 00:06:15 +0000
Message-ID: <161293.c1047309402@nixpkgs.nixlore.dev>
In-Reply-To: <161293@nixpkgs.nixlore.dev>
References: <161293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161293#issuecomment-1047309402
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A alejandra -A pkgsStatic.alejandra -A pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra -A pkgsCross.gnu32.pkgsStatic.alejandra -A pkgsCross.raspberryPi.pkgsStatic.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/3p7pnmivr0kjkb3madgpynn73ipvn3xz-alejandra-0.4.0
/nix/store/qabs3n6wkg6avmgg4zxf1bdy56hwh9qq-alejandra-static-x86_64-unknown-linux-musl-0.4.0
/nix/store/2wjxgm69zsxpb0im64bksna8109b5xm4-alejandra-static-aarch64-unknown-linux-musl-0.4.0
/nix/store/9hhcgy5kj2m1zs4i845r8f62p9pr7rci-alejandra-static-armv7l-unknown-linux-musleabihf-0.4.0
/nix/store/h2ipwqy9npcnc0aicrvbybhy1hj79jfr-alejandra-static-i686-unknown-linux-musl-0.4.0
/nix/store/pl1bphkhvxw5w8j45kyssmvgf6s3ninp-alejandra-static-armv6l-unknown-linux-musleabihf-0.4.0
/nix/store/5ggfcacw4jkddgy0jsdd8iiyvv4ia7c5-vscode-extension-kamadorueda-alejandra-1.0.0
