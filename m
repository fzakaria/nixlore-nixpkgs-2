From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.40 -> 0.41, iwd: 1.14 -> 1.15
Date: Wed, 16 Jun 2021 09:11:07 +0000
Message-ID: <126766.c862192382@nixpkgs.nixlore.dev>
In-Reply-To: <126766@nixpkgs.nixlore.dev>
References: <126766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126766#issuecomment-862192382
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxeaubrey so I cannot reproduce this issue anymore and of course I forgot to take a look at the corefile because it was removed by `coredumpctl` on my build-machine, sorry for that!. However I cannot reproduce the issue anymore.

So from my PoV there are two options:
* ignore the (perhaps flaky) test
* merge as-is as there's no way to reproduce and decide how to proceed in case it happens again.
