From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.16 -> 0.0.17
Date: Fri, 18 Feb 2022 11:47:28 +0000
Message-ID: <160499.c1044392738@nixpkgs.nixlore.dev>
In-Reply-To: <160499@nixpkgs.nixlore.dev>
References: <160499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160499#issuecomment-1044392738
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope you don't mind me asking here, but if I am on the `nixos-unstable` channel and I run `sudo nixos-rebuild --upgrade-all switch`, discord should get updated to `0.0.17`, right? It is still at version `0.0.16` and I can't figure out why.

I think the channels haven't advanced yet as there currently are unrelated issues that block this. See https://status.nixos.org/ and https://nixpk.gs/pr-tracker.html?pr=160499

You could use `master` but this is probably not a good idea. Other than that you could override the package manually.
