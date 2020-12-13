From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Sun, 13 Dec 2020 23:58:39 +0000
Message-ID: <104253.r550977719@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#pullrequestreview-550977719
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this pull-request is a little bit confusing. First of all, do I understand correctly that there is already a commit bumping `sqlite-utils` to 3.0 but forgetting to add a dependency? how was this missed before?! :scream_cat:

The `sqlite-fts4` builds fine. I don't think this PR should break anything (it's not removing dependencies, only adding them, only side-effect could be closure growth), but there was a mention of a flaky test, so I can't give it an LGTM but I don't feel like I'm qualified to request changes here, since it's so confusing ~~and the tests just plain hung up on my machine so I'm not sure what's happening~~ and the tests did fail for me, and they apparently take some time to perform.
