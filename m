From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 08:45:51 +0000
Message-ID: <131864.c888928122@nixpkgs.nixlore.dev>
In-Reply-To: <131864@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#issuecomment-888928122
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another question to @SuperSandro2000: I see that the `release-21.05` label was removed. Is this package addition too controversial to backport to release-21.05?

This is just a package addition of a non-important/non-critical piece of software (that btw. works just fine on release-21.05) which I'm using on my desktop machine.

I do agree that we should not do any controversial updates to the stable branch. For example, we should not do any major version upgrades of packages (and if we have to perhaps do it in such a way that these new major versions can live next to the existing releases), major restructurings in the Nix expression code etc.

But is this really too controversial? I personally think it's a bit silly to be forced to switch to the unstable master branch and wait for the next stable release for a single game?

What do you think?
