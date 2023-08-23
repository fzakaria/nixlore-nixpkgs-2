From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.flask-limiter
Date: Wed, 23 Aug 2023 19:02:54 +0000
Message-ID: <250994.c1690490237@nixpkgs.nixlore.dev>
In-Reply-To: <250994@nixpkgs.nixlore.dev>
References: <250994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250994#issuecomment-1690490237
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeuner This leads to many rebuilds (over 500 on Darwin and over 1000 on Linux), so I think it needs to target `staging`, which means it will take awhile to reach the unstable channel. I verified that the latest builds of `master` pass (probably because the sources are cached). Are you bypassing the binary cache in your workflow? I'm hoping we can find some way to unblock you immediately.
