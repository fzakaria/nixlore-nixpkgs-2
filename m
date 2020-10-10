From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sat, 10 Oct 2020 16:34:52 +0000
Message-ID: <97407.c706575928@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-706575928
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rmw path is what fails to build (`af7*.drv` above).  I'm pushing the partial build directory as `/nix/store/w35dra6854p4iyxnkqlnzn0c5xkcna58-nix-build-hscolour-1.24.4.drv-1` and the log as `/nix/store/84l9qcdg2zrx42fbmk0wwbd70lcj99pc-af7an5c65km09ssrk9axhdg6mmrag1rk-hscolour-1.24.4.log`.
