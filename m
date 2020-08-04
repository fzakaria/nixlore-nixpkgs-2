From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.latestKernel.login.x86_64-linux fails with Linux 5.8
Date: Tue, 04 Aug 2020 20:37:10 +0000
Message-ID: <94678.c668812818@nixpkgs.nixlore.dev>
In-Reply-To: <94678@nixpkgs.nixlore.dev>
References: <94678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94678#issuecomment-668812818
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really helpful to send systemd 245.7 to `staging` given that `nixos-unstable` will be unable to advance without it? Or are you thinking we also want to revert the `linuxPackages_latest = linuxPackages_5_8` bump in `master` for now?
