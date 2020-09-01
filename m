From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 01 Sep 2020 00:15:30 +0000
Message-ID: <91295.c684114723@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-684114723
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr @tkerber If this isn't merged soon, it will miss the 20.09 release, which would be a shame – Raspberry Pi 4 is an inch away from working flawlessly out of the box. The blocker I mentioned earlier is merged, so the build should work now. Unfortunately, I haven't been able to re-test it at the moment, because the unstable channel seems to have been blocked for days, and the unstable-small channel builds a lot of stuff from source which takes absolutely forever to do on my Raspberry Pi 4... I wonder if there's any chance to get this to the release?
