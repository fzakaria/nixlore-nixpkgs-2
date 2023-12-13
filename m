From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fetch source code from GitHub
Date: Wed, 13 Dec 2023 11:22:08 +0000
Message-ID: <255970.c1853734864@nixpkgs.nixlore.dev>
In-Reply-To: <255970@nixpkgs.nixlore.dev>
References: <255970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255970#issuecomment-1853734864
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #268130 is a good place for it.

I think, I have at least one more reason to fetch source from GitHub - tools like `github:Mic92/nix-update` don't work with `download.osgeo.org`. 

@sikmir , do you think we should add this change to #268130 to avoid another big rebuild ? I spent many hours of running nixpkgs-review for #268130 and I want to get it merged until it gets out of sync with master. Can we leave this change for next round of GEOS update ?
