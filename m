From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: 0.11.1 -> 0.11.2
Date: Sun, 25 Jul 2021 11:10:21 +0000
Message-ID: <131384.c886185707@nixpkgs.nixlore.dev>
In-Reply-To: <131384@nixpkgs.nixlore.dev>
References: <131384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131384#issuecomment-886185707
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it doesn’t need a backport. The python upgrade only happened recently, so that only affects unstable.
The only part of the changelog that looks relevant for backporting is the following, not sure if this really needs a backport though.
```
* [stability] prevent race condition - no ban if filter (backend) is continuously busy if
  too many messages will be found in log, e. g. initial scan of large log-file or journal (gh-2660)
```
