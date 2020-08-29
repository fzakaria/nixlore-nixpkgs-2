From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concourse-bin: init at 6.5.1
Date: Sat, 29 Aug 2020 21:36:23 +0000
Message-ID: <96637.c683344536@nixpkgs.nixlore.dev>
In-Reply-To: <96637@nixpkgs.nixlore.dev>
References: <96637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96637#issuecomment-683344536
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing from your last comment that you never dived into the complexities of getting Elm packaging working? That's fine by me, but did the Go part all work fine in the end?

Only thin I tried was using `buildGoModule`. It has created a working binay but did not include needed resources. Then I found the issue mentioned above and gave up.

I did not even found any docs describing how to build concourse from scratch. So everything I was doing is, at best, a wild guess.
