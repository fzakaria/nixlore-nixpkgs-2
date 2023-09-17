From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.6.7.post1 -> 1.8.0
Date: Sun, 17 Sep 2023 13:59:09 +0000
Message-ID: <255379.c1722483904@nixpkgs.nixlore.dev>
In-Reply-To: <255379@nixpkgs.nixlore.dev>
References: <255379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255379#issuecomment-1722483904
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I tried updating about a week ago and ran into the same problem, but wasnt quite sure what was going on yet.

We could disable the test that's failing but I'd rather figure out why its failing. Forgot to get back to it, but I can take a look at it now!

I'd recommend just running it with `--keep-failed` so you can check out the more detailed logs.
