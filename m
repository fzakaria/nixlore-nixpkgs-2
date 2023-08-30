From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: 0.8.2 -> 0.8.3
Date: Wed, 30 Aug 2023 17:26:11 +0000
Message-ID: <252142.c1699573024@nixpkgs.nixlore.dev>
In-Reply-To: <252142@nixpkgs.nixlore.dev>
References: <252142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252142#issuecomment-1699573024
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that x86_64-darwin does actually build successfully. There are clearly no nixosTests for darwin, and looking at the aarch64-darwin build it just runs the basic package build.

It took 27 minutes to run the emulation compile on my M1 machine. The [check for this PR](https://logs.ofborg.org/?key=nixos/nixpkgs.252142&attempt_id=33d9ece1-948d-4c21-ae7f-de4cbfc433de) timed out at an hour, so maybe it was just resource contention?
