From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Plover plugins
Date: Wed, 05 Aug 2026 22:27:31 +0000
Message-ID: <89341.c5198111980@nixpkgs.nixlore.dev>
In-Reply-To: <89341@nixpkgs.nixlore.dev>
References: <89341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89341#issuecomment-5198111980
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked `plover.withPlugins` by letting `python3Packages.plover(|_4|_5)` provide `passthru.wrapPloverExes` for people who need custom overriding and `plover.withPlugins` as its shorthand for people who don't need custom overriding.
The PR is now ready for review.
- #518828
