From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] step-ca: 0.15.15 -> 0.16.0
Date: Thu, 29 Jul 2021 19:30:22 +0000
Message-ID: <131958.c889402654@nixpkgs.nixlore.dev>
In-Reply-To: <131958@nixpkgs.nixlore.dev>
References: <131958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131958#issuecomment-889402654
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not convinced this meets the criteria for backporting looking at the changelog. The stable branch should allow people to run important things in production without having to take a second thought about whether an update could break things.

I'm waiting for https://github.com/smallstep/docs/issues/110 if they don't take too long but this is a certificate authority server and I'm not interested in messing anything up there security wise.

Edit: Still breaking it in production is not good either.
