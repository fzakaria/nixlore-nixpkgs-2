From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 09:45:24 +0000
Message-ID: <182218.c1193096866@nixpkgs.nixlore.dev>
In-Reply-To: <182218@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#issuecomment-1193096866
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its fine to do it in this PR, as long as they're both in seperate commits. I think the best course of action would be adding this new package first in a `pentablet-drivers` folder, than in the next commit you can move the `pentablet-driver` package to that folder and rename it.

Also note that if you're renaming packages, an alias should get added to `pkgs/top-level/aliases.nix`.
