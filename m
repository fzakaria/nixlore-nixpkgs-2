From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_15: run test suite and mark as broken
Date: Thu, 29 Apr 2021 08:48:18 +0000
Message-ID: <121114.c829054558@nixpkgs.nixlore.dev>
In-Reply-To: <121114@nixpkgs.nixlore.dev>
References: <121114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121114#issuecomment-829054558
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somewhat against that as someone who uses Julia for non-numeric stuff. On the other hand, if 1.6 works strictly better everywhere and 21.05 branch-off is close, maybe we should simply _drop_ 1.5

I hear that, and marking as broken does inconvenience some users. Although I think it is worth noting that julia is primarily designed to be a numerical computing language, the likes of matlab, python/numpy, etc. So a considerable chunk of the user base will be using it for those purposes, myself included. Finding pernicious floating point bugs in your code is a really really bad time. For me personally it could mean having to retract academic papers.

I'm all for killing off 1.5 though as you suggest though. I don't think there will be too much reason to keep it around once 1.6 lands.
