From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS/evalModules legacy cleanup
Date: Sat, 04 Dec 2021 15:11:50 +0000
Message-ID: <148315.c986042974@nixpkgs.nixlore.dev>
In-Reply-To: <148315@nixpkgs.nixlore.dev>
References: <148315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148315#issuecomment-986042974
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix #148343 for me.

It then started to fail with `FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/<hash>-source/kernel'`, so I also needed to apply #132688 to fix systemd-boot with specializations again.
