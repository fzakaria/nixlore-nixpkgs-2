From: "Dekker1" <Dekker1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Sat, 29 Apr 2023 01:37:21 +0000
Message-ID: <228752.c1528434136@nixpkgs.nixlore.dev>
In-Reply-To: <228752@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#issuecomment-1528434136
X-GitHub-Login: Dekker1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have much experience with Nix (although I do really like the idea behind the package management system), but if the goal is to make the MiniZinc package compatible with the official MiniZinc bundles, then you will also have to include the HiGHS solver.

If the choice was up to me, then I wouldn't include them as optional dependencies as this is not how they're seen in the official releases. They have been made optional in the build system to make development easier.
