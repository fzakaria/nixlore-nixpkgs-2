From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Mon, 24 Jul 2023 10:39:44 +0000
Message-ID: <244775.c1647661139@nixpkgs.nixlore.dev>
In-Reply-To: <244775@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#issuecomment-1647661139
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining @AndersonTorres ! I appreciate the review, and I'll make these changes if you insist. But I'd like to lodge a slight protest at this way of effecting change. I've been in this situation before:

* Someone has an idea for a new best practice for the codebase.
* A formal style guide or RFC ratifying this best practice has not yet been adopted by the community,
* But a reviewer wants some new code to adopt the new practice anyway.

This has the effect that the PR gets landed and is "weird" and at odds with the large previously existing codebase. And yet it doesn't actually save any work in the long term, since at some point someone will have to do things the "right way" by doing a full treewide change, presumably by automated means. And who knows, maybe the community will not end up adopting the practice and we'll have introduced divergence into the codebase for nothing.

I say all this without making any comment on the specific merits of the proposals, though of course they're debatable. And I salute efforts to improve the codebase. I just think it's better for new code to favor consistency with existing code and for new practices to be introduced via a proper process.
