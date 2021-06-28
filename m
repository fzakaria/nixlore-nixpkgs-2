From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] sway: 1.6 -> 1.6.1, wlroots: 0.13.0 -> 0.14.0
Date: Mon, 28 Jun 2021 10:55:19 +0000
Message-ID: <128459.c869584283@nixpkgs.nixlore.dev>
In-Reply-To: <128459@nixpkgs.nixlore.dev>
References: <128459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128459#issuecomment-869584283
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also thought you wanted to test this for ~10 days first (#127413 (comment)) - or was that just for that issue and not the backport? Additionally I though we intended to backport the wlroots update as wlroots_0_14 (#128036 (comment)) or are you against that idea?


Absolutely! Just thought I'd open it now to give other people on 21.05 the same opportunity. To make that clear, I decided to mark it as draft. (Note: I expected it to be a bit more work to backport this which is another reason why this branch exists :))

> The libdrm update is also a bit scary (lots of rebuilds) but at least I've never heard of any libdrm regressions since I started maintaining it a few releases ago or so.

My thinking was kinda simple (and perhaps dumb) here: the crash I've seen happened in a communication between sway and libdrm, so updating it to the latest version was something I wanted to try out and it works fine for me.

But as I said in the original post, I'm not so sure if that's a good idea, so we can leave it out, of course.
