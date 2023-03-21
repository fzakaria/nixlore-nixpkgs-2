From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Tue, 21 Mar 2023 23:22:55 +0000
Message-ID: <198130.r1351490815@nixpkgs.nixlore.dev>
In-Reply-To: <198130@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#pullrequestreview-1351490815
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, sorry for taking so long to get back at this. Taking time for PRs this size is always tough. I don't understand much about the specialties of nginx config, that are employed here. I very much want this merged, thanks for all the work in advance.

My current priority would be to keep this as close to upstream as possible, to make future maintenance easier. I imagine to `git diff` upstreams recommendations lots of times in the future and I want this process as easy as possible.

In regards to the code duplication I don't have concerns. Imo we can very much merge this and take care of deduplication later. This is taking long enough.
