From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: support machine protocol
Date: Fri, 25 Nov 2022 20:08:39 +0000
Message-ID: <191713.c1327860493@nixpkgs.nixlore.dev>
In-Reply-To: <191713@nixpkgs.nixlore.dev>
References: <191713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191713#issuecomment-1327860493
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This a hack that just happened to work because of our string concatenation

This is absolutely true and I'm not saying that this was a valid solution at any point (I was young and I needed `ssh-ng` ;-) ).

However: it was a way to configure distributed builds that used to work. It's perfectly fine to drop it on unstable (and thus on the next stable release), don't get me wrong on that! My only point is that it should be mentioned in the release notes because otherwise it will break silently after deploying 22.11 when you wonder why distributed builds are broken.

> It is https://search.nixos.org/options?channel=22.11&show=nix.buildMachines.*.protocol&from=0&size=50&sort=relevance&type=packages&query=nix.buildMachines.*.protocol or at which documentation part are you looking at?

I'm missing a heads-up about this in the release-notes because it's technically a breaking change (though a small one). I don't think that we can expect administrators to scan through the entire manual (or options reference) on each release, upgrading after reading the release notes should be sufficient.
