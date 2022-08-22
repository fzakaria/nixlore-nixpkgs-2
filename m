From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-cli: init at 1.2.1
Date: Mon, 22 Aug 2022 22:24:31 +0000
Message-ID: <187927.c1223234448@nixpkgs.nixlore.dev>
In-Reply-To: <187927@nixpkgs.nixlore.dev>
References: <187927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187927#issuecomment-1223234448
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put this in `pkgs/tools/security` because that's where `jd-gui` lives. Other decompilers like `jadx` live there, but others like `cfr` are in `pkgs/development/tools`. The latter makes more sense to me, but I'd appreciate input from a more experienced maintainer.
