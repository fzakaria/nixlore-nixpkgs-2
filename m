From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 21:04:46 +0000
Message-ID: <218265.c1454127636@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1454127636
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(`nixpkgs-review` evaluates with `allowBroken`)
(idk why we didn't notice this before)
(yes, it fails on master too)

We should either fix it, or drop it from the attrset. May be worth taking a look at the driver in `linuxPackages`. If the latter uses another run-file, it might be worth the effort to fix the redist module. Out of scope right now though.

P.S. I'm still not running rebase so as to keep the diffs stable while we're inspecting them
