From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
Date: Wed, 26 May 2021 10:35:55 +0000
Message-ID: <124372.c848660901@nixpkgs.nixlore.dev>
In-Reply-To: <124372@nixpkgs.nixlore.dev>
References: <124372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124372#issuecomment-848660901
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I hit this earlier today building from `release-21.05` (`a4b270df3a004cdebc830618d425e0e31d6d70b4`) but I'm a few commits behind the head of that branch.

Adding sh to `nix.sandboxPaths` fixes it as discussed above.
