From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-23.05] quartus-prime-lite: improvements & fixes
Date: Sun, 22 Oct 2023 17:37:54 +0000
Message-ID: <260906.c1774154003@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906#issuecomment-1774154003
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really want to backport that PR as a whole. You can still disable the relevant security options for quartus-prime in particular though; the other PR only sets the default.

Oh, right, I didn't even think of that!

But https://github.com/NixOS/nixpkgs/commit/c945723356c17f0570217dedefac645721d6fb70 is still a bugfix IMHO. I tested several packages and found ugly font rendering regressions in android-studio and pdfstudio that get fixed by that commit. Given that it brings back the behaviour of the previous "FHS" implementation, do you think backporting will introduce regressions?
