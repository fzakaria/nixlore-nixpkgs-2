From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Fri, 25 Jun 2021 22:22:14 +0000
Message-ID: <127982.c868862034@nixpkgs.nixlore.dev>
In-Reply-To: <127982@nixpkgs.nixlore.dev>
References: <127982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127982#issuecomment-868862034
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, this is one of the things I love about Nix. Unstable may break sometimes, but it's fairly easy to just override the broken package and roll forward.

BTW I got the hash from [searching for awscli2](https://search.nixos.org/packages?channel=unstable&show=awscli2&from=0&size=50&sort=relevance&query=awscli2), then clicking "Source" and looking at the history. There's also [`nix-versions`](https://lazamar.co.uk/nix-versions/).
