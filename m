From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-clasp: expose nodejs version to allow overriding?
Date: Thu, 23 Dec 2021 12:14:42 +0000
Message-ID: <151868.c1000264404@nixpkgs.nixlore.dev>
In-Reply-To: <151868@nixpkgs.nixlore.dev>
References: <151868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151868#issuecomment-1000264404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if overriding that from the outside would work. This uses node2nix to generate a FOD and other files which are somewhat version-specific. 

it would also be prudent to move clasp off of nodejs 10 in nixpkgs by editing and calling `./generate.sh` and then trying to build clasp, to see if it still works. Also the clasp version is outdated and the package seems unmaintained, so if you want to pick that up, that'd be great.

I myself am not a nodejs package set maintainer fwiw.
