From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Fri, 02 Oct 2020 03:03:46 +0000
Message-ID: <97370.c702501473@nixpkgs.nixlore.dev>
In-Reply-To: <97370@nixpkgs.nixlore.dev>
References: <97370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97370#issuecomment-702501473
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we're in a bit of a pickle here it seems.

1. upstream recommends gtk2 as there are some cosmetic issues with gtk3
2. upstream recommends wxgtk 3.1.x
3. wxgtk 3.1.x recommends gtk3

I was running audacity with gtk3 and it was fine (apart from a few cosmetic glitches) - I'm guessing you were using the default gtk2 version @vcunat ?
