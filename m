From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: randomize VM tmp state dir name
Date: Wed, 17 Jun 2020 11:23:45 +0000
Message-ID: <90663.c645315398@nixpkgs.nixlore.dev>
In-Reply-To: <90663@nixpkgs.nixlore.dev>
References: <90663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90663#issuecomment-645315398
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra well it is obvious that it is *intentional* right now.

But instead of just stating this and closing the issue you could have at least _tried_ to relate to the problems that multiple people are stating here - which i have also run into when debugging something.

You don't seem to even acknowledge the possibility that there is an issue that people are running into.

The fact that it hasn't been a problem for you doesn't mean it doesn't exist. I would appreciate if in scenarios like this there could at least be some sort of _discourse_:

What are the issue that people are facing? What is the suggested solution and how does it collide with existing goals? Is there something that can be done about this that you or others are less opposed to but still addresses the issue described?

I think this would give a less hostile and more encouraging impression.

**PS**: Just to clarify: i am **not saying you are _wrong_**, my concern is *purely* about the communication and not ignoring concerns:

> This is intended behavior. Ticket closed.

versus

> I see how this can be problematic but the reason for this is that we want these to be deterministic across reboots. This is all gone with your change. How are we supposed to deal with that? Are you saying we should just drop determinism? This would be a problem because <....>
