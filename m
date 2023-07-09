From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avidemux startup error, missing library (libADM_coreVideoCodec6.so)
Date: Sun, 09 Jul 2023 03:06:02 +0000
Message-ID: <239424.c1627584790@nixpkgs.nixlore.dev>
In-Reply-To: <239424@nixpkgs.nixlore.dev>
References: <239424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239424#issuecomment-1627584790
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mgurlitz I can confirm that `env LD_LIBRARY_PATH=$(dirname $(readlink -f $(which avidemux)))/../lib/ avidemux` does work.
