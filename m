From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Sun, 24 Jan 2021 02:31:23 +0000
Message-ID: <110201.c766279155@nixpkgs.nixlore.dev>
In-Reply-To: <110201@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#issuecomment-766279155
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do not use ofborg to test evaluation. This needs to be done locally or ofborg would be to busy for the important evals.

@SuperSandro2000 I understand and respect your concern.

With my prior update to 1.0.0, getting the security fix to the users was my motivation to try bump the package while no one else did the bump before me: We probably agree that keeping nixOS users safe and secure is important.
With 1.1.1 here, the situation is a bit different: The bump re-integrates the test suite and gets the manpage to users. I did it because the previous bump to 1.0.0 made me a bit more familiar with nixOS and because things seemed to go fastest if I get involved myself once more. We probably agree that these changes are *not* as important as security fixes.

Given that I am not running nixOS anywhere myself, ofborg is my only ship to get security fixes into nixOS. Can we agree that security work *is* important enough to use ofborg resources and that regular bumps *are not*? That would be fair and good with me.
