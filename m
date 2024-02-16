From: "PoisonPhang" <PoisonPhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix fails with latest github runner
Date: Fri, 16 Feb 2024 21:13:36 +0000
Message-ID: <227269.c1949343474@nixpkgs.nixlore.dev>
In-Reply-To: <227269@nixpkgs.nixlore.dev>
References: <227269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227269#issuecomment-1949343474
X-GitHub-Login: PoisonPhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in #218455, it seems that removing the definition of `LD_LIBRARY_PATH` from `~/.github-runner/.env` seems to work
