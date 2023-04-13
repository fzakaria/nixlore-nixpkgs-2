From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 13 Apr 2023 21:19:21 +0000
Message-ID: <201562.c1507622623@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1507622623
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is VERY exciting progress so far, but in my own opinion I'd rather see this in a working and good state, than in a barely held together shape. That is also in spite of some of the PRs I've made that weren't exactly pretty, or maybe more because of that.

Making sure to get things "right" ensures you won't have to return to it as often, so it seems more ideal to get the relevant parts done now. If you can't find a reasonable way to use clangUseLLVM, then I don't see a problem leaving it out. If you can't mangle CMake to use non-vendored dependencies, then leaving out what doesn't work seems okay to me. Of course, it ought to work in a sandboxed environment, so fetching dependencies during the build is probably less than ideal. And using openssl archive instead of the packaged version is definitely not ideal either.

But, those are my opinions and shouldn't be considered rule. If it is in as good a state as you can reasonably get it, and no one else has good tips on how to improve it, then I'm all for it. For now, it does appear that there are still some ways forward that could improve the PR without facing a wall.
