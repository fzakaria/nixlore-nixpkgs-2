From: "crvdgc" <crvdgc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: undefined symbol __clock_nanosleep in librt.so
Date: Tue, 06 Apr 2021 06:44:54 +0000
Message-ID: <95425.c813868622@nixpkgs.nixlore.dev>
In-Reply-To: <95425@nixpkgs.nixlore.dev>
References: <95425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95425#issuecomment-813868622
X-GitHub-Login: crvdgc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's a reliable work-around. I entered the project's nix-shell and used its cabal to build HLS from source (`./cabal-hls-install <target>`). The produced binary works fine for the project.
