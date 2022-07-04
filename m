From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 04 Jul 2022 21:27:18 +0000
Message-ID: <179822.c1174400453@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#issuecomment-1174400453
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lostnet things a bit more complicated. It is failed since https://github.com/mozilla/gecko-dev/commit/9aa3587bbf0416dd2eb5b614f7b301c71c64286b 

The patch wasn't needed at all, it was a wrong lead which I forgot to remove.

I may hack build system a bit more to allow using both system's icu and nspr, but it seems quite ugly.

P.S. I've added a note with a link to root cause. Maybe one day someone will fix it.
