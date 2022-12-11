From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] npmHooks.npmCheckHook: init
Date: Sun, 11 Dec 2022 21:29:47 +0000
Message-ID: <205234.c1345661341@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234#issuecomment-1345661341
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, like, do people actually do that? Is it abnormal? If that question makes sense, that is.

I would say that's normal enough, or at least I've at least seen it before and doubt anyone would argue against it. It gives you granular commits (which would be my preference between the two anyway) + no intermediate breakage for people bisecting (which I'm not sure how much of that concern we really need to cater to)

But it's also something that is pretty minor in this case so I have no strong feelings either way really, if you have a preference
