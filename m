From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: G'Mic missing from Krita
Date: Mon, 06 Jun 2022 12:12:39 +0000
Message-ID: <163645.c1147381275@nixpkgs.nixlore.dev>
In-Reply-To: <163645@nixpkgs.nixlore.dev>
References: <163645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163645#issuecomment-1147381275
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from `krita` `5.0.0` the `gmic-qt-krita` package won't work with Krita. Krita team forked `gmic-qt` and Krita will only work with that fork: https://invent.kde.org/graphics/krita/-/blob/2e15682e6e0827b4cdf90b1be18db7e97370a7af/README.packagers.md

It would take some effort to implement the build process mentioned in the README since cmake and make need to be invoked multiple times. (Probably need to manually write the whole `configurePhase` and `buildPhase`)
