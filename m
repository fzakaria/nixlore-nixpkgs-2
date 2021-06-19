From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate nix-index into wrapped and unwrapped versions
Date: Sat, 19 Jun 2021 15:37:09 +0000
Message-ID: <106515.c864421680@nixpkgs.nixlore.dev>
In-Reply-To: <106515@nixpkgs.nixlore.dev>
References: <106515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106515#issuecomment-864421680
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think separating into unwrapped and wrapped versions is fine from my standpoint. Of course, using another Nix version could break more things, but if the wrapped version is the default, anyone using the unwrapped version choose so by themselves. In any case, if there are things that break with newer nix versions, we should fix those in nix-index.
