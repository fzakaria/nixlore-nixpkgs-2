From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Thu, 07 Sep 2023 22:47:05 +0000
Message-ID: <253879.c1710856267@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1710856267
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that fixes it, I should probably review and maybe merge #244428 so we can get a warning that more explicitly says to go check if npm did an oopsy and generated a busted lockfile yet again that the upstream project committed

I eventually do have an idea that will allow that stuff to work with supplied FOD hashes despite npm's madness, but I still need to refactor a good bit of code for that to be implemented
