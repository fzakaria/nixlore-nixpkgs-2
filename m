From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.sentry-sdk` build failure on x86_64-linux as of `891d0226`
Date: Mon, 18 Apr 2022 23:37:52 +0000
Message-ID: <169130.c1101857181@nixpkgs.nixlore.dev>
In-Reply-To: <169130@nixpkgs.nixlore.dev>
References: <169130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169130#issuecomment-1101857181
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to find the exact commit that caused these failures, since it was interlaced a bunch of other commits that broke dependencies. 

Created https://github.com/getsentry/sentry-python/issues/1398 upstream. We'll see what they say. We're not doing any patching of required dependency versions, so the test suite ought to be passing.
