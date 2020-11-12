From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: libupnp-1.12.0: 1 advisory [7.5]
Date: Thu, 12 Nov 2020 04:14:28 +0000
Message-ID: <90882.c725822005@nixpkgs.nixlore.dev>
In-Reply-To: <90882@nixpkgs.nixlore.dev>
References: <90882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90882#issuecomment-725822005
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Fixed in 1.12.2  - but upstream never actually released that version! https://github.com/pupnp/pupnp/commit/c805c1de1141cb22f74c0d94dd5664bda37398e0

Note: 1.12.2 was never released - another X months of commits were added and 1.14.0 was born.

I can't see any reason why we can't go to 1.14.0 but I would like a second and third opinion.

In theory we could just backport the security fix...

Thoughts?
