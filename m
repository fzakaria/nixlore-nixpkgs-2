From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.21.0 -> 0.21.1
Date: Sat, 23 Apr 2022 16:02:15 +0000
Message-ID: <169934.c1107526357@nixpkgs.nixlore.dev>
In-Reply-To: <169934@nixpkgs.nixlore.dev>
References: <169934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169934#issuecomment-1107526357
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kira-bruneau noticed you posted something last time about darwin breakage. I couldn't find a way to fix the breakage on darwin and was imagining that most usage was on linux anyway. Sorry about the disturbance!

Oh no problem! That's probably still a fair assumption 😅. We use vector as part of our dev flake at work and I just noticed the darwin build broke trying to do an update. It's not exactly a huge deal though, since we can just to pin to the old version for now.

Do you have an idea of what was wrong with using kafka? I can spend a bit of time looking into this at some point 🙂 I kind of let my maintenance slide though, and I have a blacklog of other things I probably want to get through first 😓

I'm just waiting on the Linux build to finish right now, but it looks like you just pushed some changes to disable the tests 😅
