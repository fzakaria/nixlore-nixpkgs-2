From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Mon, 19 Dec 2022 18:41:20 +0000
Message-ID: <204031.c1358086485@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1358086485
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @spikespaz yes, I still think it's better to have it officially packaged in Nixpkgs though, and the flake uses dream2nix which won't work in Nixpkgs.

Looking at their package tho they are adding even more libraries for example one for notifications (electron dependency).
Maybe it would be worth to merge those changes into this PR? Just to make sure everything works.
https://github.com/fufexan/webcord-flake/blob/master/overrides/nodejs/default.nix#L35
