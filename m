From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: require big-parallel on large, slow builds
Date: Tue, 08 Mar 2022 13:02:10 +0000
Message-ID: <120679.c1061752757@nixpkgs.nixlore.dev>
In-Reply-To: <120679@nixpkgs.nixlore.dev>
References: <120679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120679#issuecomment-1061752757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! 🤔 I was building it as part of https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nix/default.nix#L22-L36

Maybe we should only remove it as part of the override.

Edit: lets move the discussion to the PR you already found. #163313
