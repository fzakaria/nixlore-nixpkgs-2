From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix installer updates shell profiles for the wrong user
Date: Thu, 01 Sep 2022 04:15:08 +0000
Message-ID: <189043.c1233718439@nixpkgs.nixlore.dev>
In-Reply-To: <189043@nixpkgs.nixlore.dev>
References: <189043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189043#issuecomment-1233718439
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'm not seeing anything Nix-related in either my `~/.bashrc` or `~/.profile`... Is there any way this could still be messing something up there or is that likely to be a separate issue?

That is almost certainly an unrelated issue, if you're seeing a problem.  The guard I added in the PR doesn't change the behavior of the installer, it just prevents the warning by passing explicitly an configuration which was being inferred (and warned about) previously.
