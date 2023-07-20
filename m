From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.setupCudaHook: init
Date: Thu, 20 Jul 2023 22:29:29 +0000
Message-ID: <233581.c1644702533@nixpkgs.nixlore.dev>
In-Reply-To: <233581@nixpkgs.nixlore.dev>
References: <233581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233581#issuecomment-1644702533
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge that seems like a lot of breakages for stuff that this didn't touch, right?

Would you try running `nixpkgs-review` with `--checkout commit` so it checks out your branch instead of trying to merge it into master? I suspect recent (unrelated) changes in master might be the cause.
