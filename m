From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS responses are cached
Date: Wed, 17 Nov 2021 07:36:05 +0000
Message-ID: <135888.c971313638@nixpkgs.nixlore.dev>
In-Reply-To: <135888@nixpkgs.nixlore.dev>
References: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-971313638
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. I set up a test case that shows how to reproduce this and I based it on the original commit where nscd caching was supposedly disabled. It doesn't work even back then: [f9a5a65801889df5848eff0d90b2edeee0fe390a](https://github.com/flyingcircusio/nixpkgs/commit/f9a5a65801889df5848eff0d90b2edeee0fe390a)

I guess next step would be debugging nscd?!? Le sigh.

Anyone got a better idea?
