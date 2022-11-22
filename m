From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Tue, 22 Nov 2022 18:59:48 +0000
Message-ID: <117126.r1190592319@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#pullrequestreview-1190592319
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Izorkin I know this has been going on for over one and a half years and I'm sorry for that.

I have had multiple issues with this PR. In the beginning I told you that I don't feel comfortable merging code that isn't tested. Than I oftentimes had trouble getting to the gist of what you are actually doing here or what problem you are fixing.

But now that I have looked at the code for a about a few dozen times, I realize that maybe the whole idea of supporting remote PostgreSQL dbs was a mistake in that it adds too much complexity to the module than we are able to maintain at the moment.

Nevertheless I'm willing to give it another try. I'd be even okay if this goes forward without the test I wanted from you. We can add it at a later time, when the code duplication problems have been solved.
