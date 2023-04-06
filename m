From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable tests if cross
Date: Thu, 06 Apr 2023 04:15:43 +0000
Message-ID: <224903.c1498469761@nixpkgs.nixlore.dev>
In-Reply-To: <224903@nixpkgs.nixlore.dev>
References: <224903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224903#issuecomment-1498469761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the manpages build when we use `buildPackages.python3Packages.sphinx` instead of `python3.pkgs.sphinx` and move `check` to `buildInputs`.

Done: 20860bf1129d1290de20bf378968720ce1105fb1

Note: it's easier to keep track of requests like this if you leave them as resolvable review comments.

> * synctex support works when texlive.bin cross-compiles, so I'd love to get

I left [a review](https://github.com/NixOS/nixpkgs/pull/223303#pullrequestreview-1374018386).
