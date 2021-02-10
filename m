From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.7 -> 1.7.8
Date: Wed, 10 Feb 2021 21:19:43 +0000
Message-ID: <110374.c777043424@nixpkgs.nixlore.dev>
In-Reply-To: <110374@nixpkgs.nixlore.dev>
References: <110374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110374#issuecomment-777043424
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > haxe 4.0.x and 4.1.x need extlib 1.7.7 but haxe 4.2.0 needs extlib 1.7.8
> > it seems that we need both
> 
> Maybe the upstream patches would apply cleanly on the older versions? Then we wouldn't need to keep two extlib versions around.

Actually, I do not think older Haxe's are worth including in official nixpkgs, `haxe 4.2.0` + `extlib 1.7.8` is good enough.

I added all the intermediate versions to local `nixpkgs` just to bisect problems migrating from `3.4.x`
