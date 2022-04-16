From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: 6.4.0 -> 7.1.0
Date: Sat, 16 Apr 2022 16:38:26 +0000
Message-ID: <167900.c1100703628@nixpkgs.nixlore.dev>
In-Reply-To: <167900@nixpkgs.nixlore.dev>
References: <167900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167900#issuecomment-1100703628
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the only use of `unlink` in the package codebase is in:

That's where I looked into initially as well, but apparently, it's not where things fail, but they fail where `octave-cli pkg build` is running. Let's keep track this in #168943 .

> I will not be able to look into this issue in-depth until after the first week of May, again due to school.

Best of luck with that!
