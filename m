From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.9 -> 4.0.7
Date: Mon, 21 Jun 2021 07:51:53 +0000
Message-ID: <127384.c864810872@nixpkgs.nixlore.dev>
In-Reply-To: <127384@nixpkgs.nixlore.dev>
References: <127384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127384#issuecomment-864810872
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or is there any consent on including the unfree version into nixpkgs (which is, by the way, not reflected in this PR)?

I'm not aware of any of this. In fact I closed one of the auto-update PRs for graylog just a few days ago.

I think the fact that the license in the meta-section wasn't updated accordingly confirms that this change was unintended. So we can either revert back to the open-source variant or fix the license, since you're the maintainer (and I'm not using graylog anymore, so I don't have a strong opinion on this), I'd say it's up to you :) 

But if we revert, we should also ask ryantm to exclude graylog from r-ryantm to avoid further of these accidents.
