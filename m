From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libogg: 1.3.4 -> 1.3.5
Date: Wed, 15 Sep 2021 09:00:49 +0000
Message-ID: <137973.c919834005@nixpkgs.nixlore.dev>
In-Reply-To: <137973@nixpkgs.nixlore.dev>
References: <137973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137973#issuecomment-919834005
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, so long as thats not so many rebuilds that this should be staging.

Rebased against master. Applied suggestions by @SuperSandro2000 .

What is the rule of thumb for `staging` vs `master` decision? Something like 5k+?

From red color of `10.rebuild-linux: 501+` label I assumed 500 is big enough. But `10.rebuild-linux: 2501-5000` does not look as scary and now I'm confused :)
