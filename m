From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad.libraries.packages3d: reduce size to allow caching
Date: Sun, 20 Aug 2023 10:10:24 +0000
Message-ID: <248517.c1685245085@nixpkgs.nixlore.dev>
In-Reply-To: <248517@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517#issuecomment-1685245085
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you comment why in the commit message?

done, thanks for pointing that out

> Is stepreduce really needed / fully safe?

i think the advantage it brings is worth it
(note that it makes the compressed NAR around 35% smaller vs just zip)
the author has done some work verifying its output
https://archive.fosdem.org/2020/schedule/event/step_reduce/
(and also points out that this makes KiCad's board outputs smaller too)

i believe the reason for the lack of adoption is mostly that people (including me) forgot about it or were too busy to apply it (i think the KiCad library team consisted of 0 people at some point)

i've asked the author if he could tag a release and got a positive response
but between managing the KiCad project and next month's KiCon,
i suspect he's got a few more urgent things to attend to :)
