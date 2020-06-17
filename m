From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis warns about transparent huge pages support in kernel
Date: Wed, 17 Jun 2020 21:30:22 +0000
Message-ID: <90602.c645635547@nixpkgs.nixlore.dev>
In-Reply-To: <90602@nixpkgs.nixlore.dev>
References: <90602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90602#issuecomment-645635547
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as another solution does not fail loudly in containers, i.e. reintroduce bug https://github.com/NixOS/nixpkgs/issues/71414 which we fixed by switching to sysctl. I’m game.

But my question is: Is the broken since that "fix"? Can others reproduce this issue? Or is maybe @aanderse running redis in a container where this line doesn’t take effect?
