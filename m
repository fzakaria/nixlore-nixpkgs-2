From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix a few changed github usernames
Date: Fri, 21 Apr 2023 10:01:16 +0000
Message-ID: <227407.c1517587644@nixpkgs.nixlore.dev>
In-Reply-To: <227407@nixpkgs.nixlore.dev>
References: <227407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227407#issuecomment-1517587644
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a script for this you can just run. It's `maintainers/scripts/fix-maintainers.pl`.

Nice, more convenient than my curl+jq bash oneliner :) Unfortunately it's also case sensitive, which makes it generate a bunch of noisy "renames" that aren't actually renames. I've checked that with this PR applied locally it doesn't find anything else than false positives.
