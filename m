From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Fri, 04 Mar 2022 22:44:58 +0000
Message-ID: <136166.c1059585263@nixpkgs.nixlore.dev>
In-Reply-To: <136166@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#issuecomment-1059585263
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason `find-headers.patch` was removed? This breaks at least 1 package (`klystrack`) that expected `sdl2-config --cflags` to return include paths to all SDL2 packages in the `buildInputs`, not just the hardcoded `SDL2.dev`: https://hydra.nixos.org/build/167997249/nixlog/2
