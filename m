From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Fri, 03 Dec 2021 19:18:49 +0000
Message-ID: <148197.c985767334@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-985767334
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FOD really decreases the impact of the size here.

Impact for *downloads*, I suspect. But the impact for size at rest is still problematic.

Did I understand the problem right?

Are there any limitations in making discrete packages rather than a multiple-output derivations to be aware of?

* * *

I would also add that... ewww... I don't like an "hopefully actually fixed output" derivation like this. We're running the `make install` steps. It's not guaranteed to be fixed. I actually liked being able to remove one more of those.
