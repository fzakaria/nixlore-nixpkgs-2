From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Tue, 30 May 2023 20:22:22 +0000
Message-ID: <235036.c1569041472@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1569041472
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a NixOS+GPU machine to test this atm, but changes LGTM. thanks @Kiskae !

Given that `libnvoptix` has gone from 200mb to 58mb it probably won't work without symlinking `/usr/share/nvidia -> /run/opengl-driver/share/nvidia` so the data blob can be found.
