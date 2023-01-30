From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages treewide: strictDeps all packages
Date: Mon, 30 Jan 2023 04:18:47 +0000
Message-ID: <162385.c1407973091@nixpkgs.nixlore.dev>
In-Reply-To: <162385@nixpkgs.nixlore.dev>
References: <162385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162385#issuecomment-1407973091
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No new regression on aarch64-darwin!
> 
> Stange in the list I see multiple package I fixed on master like `ocamlPackages.arp` it build fine on x86_64-darwin what can be the error ?

It fails on my aarch64-darwin machine (both on master and this PR) in checkPhase. I'm guessing there is a flaky test that hasn't been caught on Hydra.
