From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse does not get built by Hydra
Date: Tue, 13 Jul 2021 17:21:05 +0000
Message-ID: <130101.c879264706@nixpkgs.nixlore.dev>
In-Reply-To: <130101@nixpkgs.nixlore.dev>
References: <130101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130101#issuecomment-879264706
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The passing build is [3.6 MB](https://nix-cache.s3.amazonaws.com/log/w03fbpcl4535j4aqwf9wrlkgb0vs5nxx-clickhouse-20.11.4.13.drv) uncompressed, 50 KB gzip-compressed as delivered by Hydra.

The failing build https://hydra.nixos.org/build/147474186 doesn't have any log file, not even a cut-off one.

If I buld the one from commit 45fc7d4a35c5343e58541a7847f6415654ccbb37 on my own machine, its log output is 3.1 MB uncompressed, so that's actually less than the passing build had.
