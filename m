From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build gamescope
Date: Sun, 06 Nov 2022 18:59:22 +0000
Message-ID: <189464.c1304869510@nixpkgs.nixlore.dev>
In-Reply-To: <189464@nixpkgs.nixlore.dev>
References: <189464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189464#issuecomment-1304869510
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It wasn't broken when it was first backported, and it is not broken in master. Seems `stb` is missing a pkgconfig file again. I fixed that in one of the original PRs but I'm not sure how it got reverted on the release branch. I'll see if I can get a fix up soon.
