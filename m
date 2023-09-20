From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Wed, 20 Sep 2023 02:00:11 +0000
Message-ID: <245394.c1726770124@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1726770124
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Report: `hub` is working without need for additional modifications.

Although it seems it has a backend component that is not activated, I really don't know what purpose it serves, as everything seems to be working without it. Maybe issues will crop up while integrating other services like `todo` and `lists`, but for now I will give it a passing mark.

@tomberek everyone has better things to do than reviewing NixOS modules, so it's understandable, don't worry!
In any case, when you will have time to get your hands on this, please take into account that, even if some of the updated services won't work right off the bat, chances are that they didn't work at all in the first place, so their malfunction should not be a blocker for this PR. In addition, I have a bunch of fixes ready for at least half of them, so as soon as this PR lands, I can rapid-fire fixup PRs and stabilize much of the Sourcehut module in a short time. Maybe we could begin moving in that direction by undrafting this PR?

Next up, I don't know if I will move towards `hg` or `todo`. I am a little scared of `todo` because it seems to be assuming the presence of a mail server, so I might have to set that up in order to just test the service (ugh~). In any case, a mail server is needed for testing `lists` nonetheless, so might as well get going. I don't know, I'll sleep over it...
