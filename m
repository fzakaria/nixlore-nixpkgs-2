From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb: use ffmpeg instead of ffmpeg_3
Date: Fri, 28 May 2021 00:11:13 +0000
Message-ID: <123487.c850021940@nixpkgs.nixlore.dev>
In-Reply-To: <123487@nixpkgs.nixlore.dev>
References: <123487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123487#issuecomment-850021940
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

@dotlambda Okay, change of plans: I'd LGTM this PR, because it does  not cause the test failure. The tests are already failing with ffmpeg_3, and it's not `mediatomb` that is failing but `gerbera` which is tested in the same run.

Unfortunately gerbera is set as the new default, see #100348. So with hopefully getting `mediatomb` to build and run with this PR, we might ensure that this is still usable in 21.05 in case `gerbera` is really broken and not just its test.
