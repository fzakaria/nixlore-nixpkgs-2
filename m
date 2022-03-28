From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: honor systemdSupport attr
Date: Mon, 28 Mar 2022 13:01:13 +0000
Message-ID: <160967.c1080619972@nixpkgs.nixlore.dev>
In-Reply-To: <160967@nixpkgs.nixlore.dev>
References: <160967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160967#issuecomment-1080619972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this might be an https://github.com/ofborg?type=source bug.

I highly doubt that. Ofborg merges the branch before building. Can you try rebasing your branch on master and try again.

> is there some way for me to get the exact git commit-hash and exact nix-build command line that was used in a build?

No but you can use nixpkgs-review to get close enough.
