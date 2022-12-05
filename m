From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Mon, 05 Dec 2022 17:54:32 +0000
Message-ID: <202408.r1204918069@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#pullrequestreview-1204918069
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your PR and the extensive explanations you provided with it.

I have some minor nits and questions but this looks like it is more or less ready to go. Also there seem to be some merge conflicts remaining.

@Izorkin The changes regarding `SyslogIdentifier` and `mastodon.target` didn't have anything to do with the scope of this PR.  Please propose changes like this in separate PRs that just tackle one issue at a time, instead of sneaking them in in reviews. Makes the review process easier. For now I'd say the changes are uncontroversial enough to keep them in.
