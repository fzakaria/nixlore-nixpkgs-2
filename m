From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/phosh: init
Date: Mon, 08 Aug 2022 06:52:36 +0000
Message-ID: <173108.c1207736977@nixpkgs.nixlore.dev>
In-Reply-To: <173108@nixpkgs.nixlore.dev>
References: <173108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173108#issuecomment-1207736977
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is passing:
> 
>     * on x86_64 ofborg: https://github.com/NixOS/nixpkgs/pull/173108/checks?check_run_id=7687825361
> 
>     * locally (tested via `nix-build . -A nixosTests.phosh`).
> 
> 
> This is failing on aarch64 ofborg: https://logs.nix.ci/?key=nixos/nixpkgs.173108&attempt_id=455cc027-e508-480b-9d56-786702b17dd7
> Screenshots in `$out`

Ok, this time the ofborg error is related to this actual test... as long as this is supposed to work on aarch64, we gonna get this test fixed, regardless if it works on some other machine. In the future it will has to be solid in the CI, too. Any chance that there might be some big-noisy-machine-multicore-flakiness?
