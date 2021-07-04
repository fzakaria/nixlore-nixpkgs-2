From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cataclysm-dda: 0.E-3 -> 0.F, cataclysm-dda-git: 2020-12-09 -> 2021-07-03
Date: Sun, 04 Jul 2021 16:58:41 +0000
Message-ID: <129150.c873625614@nixpkgs.nixlore.dev>
In-Reply-To: <129150@nixpkgs.nixlore.dev>
References: <129150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129150#issuecomment-873625614
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `OSX_MIN` to `stdenv.targetPlatform.darwinMinVersion`. Upstream Makefile will default to 10.9 at the highest, and `darwinMinVersion` is higher than that, so I assume it's safe.
