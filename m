From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: enable multiple instances of redis-server
Date: Thu, 09 Dec 2021 13:30:04 +0000
Message-ID: <142635.c989854159@nixpkgs.nixlore.dev>
In-Reply-To: <142635@nixpkgs.nixlore.dev>
References: <142635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142635#issuecomment-989854159
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this interacts with #148456 more than any other module so that's fine.
Peeking at the PR, it seems that "" instead of "default" could be a decent choice if it means that the module logic is simpler and more predictable.
Please do add instructions to the release notes and explain the occurrences of "" using inline comments, so other maintainers know what's going on.

That all said, I will leave the review to maintainers who use redis.
