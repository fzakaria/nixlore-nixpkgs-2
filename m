From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 16 Aug 2023 02:33:55 +0000
Message-ID: <248547.c1679875821@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1679875821
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree, and think this is pretty important. The glibc maintainers will have a much better idea of what kind of complications/benefits such a change could cause.

OTOH @oxij may not get an entirely unbiased hearing there, since this feature is useful almost exclusively for closed-source software.  I dunno.

I would support merging this as off-by-default (i.e. an extra `glibc-with-ldfallback`, opt-in) immediately while trying to upstream the patch in parallel.  If that process bogs down we can revisit this, with the benefit of people (besides the author and a few others) having used it in the meantime.
