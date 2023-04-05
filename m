From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Wed, 05 Apr 2023 19:43:28 +0000
Message-ID: <224848.r1373509873@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#pullrequestreview-1373509873
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You'll also need to add `xmrig-cuda` in `pkgs/top-level/all-packages.nix`, so that it's accessible via `nix build .#xmrig-cuda` or `nix-build -A xmrig-cuda`

I guess it's a lot of comments, but the bright side is that this way your `xmrig-cuda` is likely to stay compatible with nixpkgs for longer (and maybe even kept up to date by other people)
