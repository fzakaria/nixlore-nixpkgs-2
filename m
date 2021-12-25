From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sat, 25 Dec 2021 12:59:11 +0000
Message-ID: <150285.c1001014606@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-1001014606
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of testing, I noticed that we cannot use Microsoft accounts if we recompile from sources, see https://github.com/MultiMC/Launcher/issues/4087.

Maybe the best option would be:
1. Update/rename multimc to devlauncher, a version recompiled from sources that cannot use Microsoft login.
2. Add another non-free package named `multimc-bin` which uses the upstream binary <https://files.multimc.org/downloads/mmc-stable-lin64.tar.gz>.
