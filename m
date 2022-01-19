From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 19 Jan 2022 17:47:38 +0000
Message-ID: <155655.c1016713598@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1016713598
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things that would really help making it easier to deploy when mixing channels/glibcs spring to mind: The first one being an option that allows me to add more glibc packages that will be linked as well. This would be really great.
The second thing is more optional (to me at least) and I neither know how fesible it is nor how much the effort would be worth it. Couldn't we scan the system closure for glibcs somehow? This way we could automatically populate the option that I mentioned above.

**Edit**: Just to make sure I'm not misunderstood, I love the work that is being done here but since this is a very global change I'd rather ask for every niche case to be thought of
