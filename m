From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alejandra: 0.4.0 -> 0.5.0
Date: Wed, 23 Feb 2022 21:52:15 +0000
Message-ID: <161581.c1049249724@nixpkgs.nixlore.dev>
In-Reply-To: <161581@nixpkgs.nixlore.dev>
References: <161581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161581#issuecomment-1049249724
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-build -A alejandra -A pkgsStatic.alejandra -A pkgsCross.aarch64-multiplatform.pkgsStatic.alejandra -A pkgsCross.armv7l-hf-multiplatform.pkgsStatic.alejandra -A pkgsCross.gnu32.pkgsStatic.alejandra -A pkgsCross.raspberryPi.pkgsStatic.alejandra -A vscode-extensions.kamadorueda.alejandra

/nix/store/ak0qy6c1flcv5dc5vzx37kcfmbxq1384-alejandra-0.5.0
/nix/store/63ysrp1v10d3lhnvn2rgwsqm5a12x35v-alejandra-static-x86_64-unknown-linux-musl-0.5.0
/nix/store/d7g4w2sxnf1j5sj6x4wnccij372rq0lc-alejandra-static-aarch64-unknown-linux-musl-0.5.0
/nix/store/wnfbvlrpvlic53djyp3ib08j59ch8sl7-alejandra-static-armv7l-unknown-linux-musleabihf-0.5.0
/nix/store/dl7q5liiinmrrszbf7jz1f8rbmiy2gl0-alejandra-static-i686-unknown-linux-musl-0.5.0
/nix/store/5w0kyjk0rab06qlrm4gzh1gv1z2fbvdi-alejandra-static-armv6l-unknown-linux-musleabihf-0.5.0
/nix/store/9wbwh2llnksmrv55jlczdrgifggrhnd2-vscode-extension-kamadorueda-alejandra-1.0.0
