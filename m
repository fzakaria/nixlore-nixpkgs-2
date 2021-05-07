From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-archive: unbreak
Date: Fri, 07 May 2021 14:24:37 +0000
Message-ID: <122023.c834450597@nixpkgs.nixlore.dev>
In-Reply-To: <122023@nixpkgs.nixlore.dev>
References: <122023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122023#issuecomment-834450597
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Thanks; I have squashed the commits now. Also included is the result of `regenerate-hackage-packages.sh` (although FYI, I had to do `export LC_ALL=C.UTF-8` to avoid a certain `commitBuffer: invalid argument (invalid character)` error on my Debian 10).
