From: "gridbugs" <gridbugs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init bsnes hd
Date: Fri, 23 Jul 2021 12:11:23 +0000
Message-ID: <130166.c885594890@nixpkgs.nixlore.dev>
In-Reply-To: <130166@nixpkgs.nixlore.dev>
References: <130166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130166#issuecomment-885594890
X-GitHub-Login: gridbugs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SuperSandro2000! I committed all your suggested changes and replaced the `installPhase` and `buildPhase` sections with `makeFlags` and `enableParallelBuilding` and squashed the result into a single commit. I've confirmed that patching the macos part of the makefile doesn't affect the build on linux and I've retested building/running on macos and linux.
