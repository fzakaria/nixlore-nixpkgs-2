From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see the documentation in Evince
Date: Sun, 19 Sep 2021 20:21:31 +0000
Message-ID: <137269.c922530887@nixpkgs.nixlore.dev>
In-Reply-To: <137269@nixpkgs.nixlore.dev>
References: <137269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137269#issuecomment-922530887
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so what I can reproduce is that:
* no yelp -> nothing happen
* yelp in systemPackages (i.e. `which yelp` -> `/run/current-system/sw/bin/yelp`) then evince opens it correctly
* yelp in userProfile (i.e. `which yelp` -> `~/.nix-profile/bin/yelp`)  then nothing happens again

if I open yelp by itself it works, if I put yelp in systempackages *only* it works

I'm on plasma5 now but in gnome (I tried it briefly) it happens the same
