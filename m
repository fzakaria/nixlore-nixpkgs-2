From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.23 -> 1.24
Date: Thu, 27 Oct 2022 08:19:56 +0000
Message-ID: <194551.c1293164236@nixpkgs.nixlore.dev>
In-Reply-To: <194551@nixpkgs.nixlore.dev>
References: <194551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194551#issuecomment-1293164236
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg unfortunately tested 5.15: https://logs.nix.ci/?key=nixos/nixpkgs.194551&attempt_id=cb2350f5-c8ae-47c9-9979-597656fd6311

..and I don't reproduce with nix develop + allnoconfig + reenable BTF, so this is going to take me quite a while to investigate in details/fix.
Let's revert for now; please say if you want me to open a PR for the revert, I'll focus on reproducing for now...
