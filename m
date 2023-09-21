From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamassassin: install default rules
Date: Thu, 21 Sep 2023 10:51:28 +0000
Message-ID: <184788.c1729327289@nixpkgs.nixlore.dev>
In-Reply-To: <184788@nixpkgs.nixlore.dev>
References: <184788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184788#issuecomment-1729327289
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for offering. I've rebased this and updated it to use the latest ruleset tarball upstream.

I'm not actually running this version of spamassassin on my mail server (it's on NixOS 23.05 so still has spamassassin 3.4.6). But I gave this one a rudimentary test by running `result/bin/spamassassin -t` and piping in an old spam sample and I see it's applying the ruleset as expected.
