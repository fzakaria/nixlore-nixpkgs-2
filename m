From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.max-jobs defaults to auto which doesn't match nix's default
Date: Fri, 25 Aug 2023 00:20:10 +0000
Message-ID: <198668.c1692579374@nixpkgs.nixlore.dev>
In-Reply-To: <198668@nixpkgs.nixlore.dev>
References: <198668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198668#issuecomment-1692579374
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe Nix needs a better scheduler. Something based on the load average may be a way to allow more than 1 without greatly overloading the machine with jobs that do parallel building.  Something like allow spawning jobs while the load average is less than the core count. However it is more of an art than a science so it will be years of tuning to get it to work well.
