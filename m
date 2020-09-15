From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Tue, 15 Sep 2020 06:51:39 +0000
Message-ID: <97996.c692505889@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692505889
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Should that be in the same PR? It's not caused by this branch, it fails to build on master too, just with:~~
```nix-build . -A pkgs.python2Packages.trytond
error: bcrypt-3.2.0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
NVM I guess that makes sense if it's bcrypt related
