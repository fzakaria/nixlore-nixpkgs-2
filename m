From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse.assets: work around `cannot execute: required file not found`
Date: Fri, 25 Aug 2023 10:32:52 +0000
Message-ID: <239555.c1693149416@nixpkgs.nixlore.dev>
In-Reply-To: <239555@nixpkgs.nixlore.dev>
References: <239555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239555#issuecomment-1693149416
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this one was super-weird. I have mostly observed it on my build-hosts (and builders from my employer) even though the h.n.o. build seemed fine mostly. And I'd like to stress that this wasn't a one-time issue, it happened frequently and I could observe via `breakpointHook` that the required files were indeed unpatched. Until today I have no idea unfortunately what caused this and this was mostly a workaround (because that implementation worked fine on all hosts it's not a regression at least).

However now that I look back at this PR I realize that I haven't documented precisely enough what was wrong here, sorry for that!

Would you mind referencing my comment if you're touching discourse anyways otherwise I'll try to do it soonish.
