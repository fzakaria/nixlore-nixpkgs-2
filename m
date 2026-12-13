From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockpit: do not clean certificates in ws-certs.d
Date: Sun, 13 Dec 2026 14:05:57 +0000
Message-ID: <601551.c7673736678@nixpkgs.nixlore.dev>
In-Reply-To: <601551@nixpkgs.nixlore.dev>
References: <601551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601551#issuecomment-7673736678
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Yep lgtm, I was gonna do this yesterday from my phone but forgot to lol
> > 
> > 
> > I did it through my phone using the OpenCode app. Told it to replicate the bug as NixOS test then build the fix and use the test to guide. I had to do a follow up to remove comments and then reached a state good enough to undraft and show to people.
> 
> Oh I was gonna do it through the GitHub mobile editor since it's a 1 character fix. I didn't think to make a test for it tho

Regression tests are always welcome. I use the tests to check wether it is approved so a PR r-ryantm sends can  be approved only from the context it gives. If someone spot a issue, I (or deepseek) add a test to it then fix the issue. I only had to follow up it to remove comments. I always start drafted so it doesn't ping people before I actually review it.
