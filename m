From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmaster: init at 1.0.0
Date: Tue, 10 Jan 2023 16:03:32 +0000
Message-ID: <203020.c1377493181@nixpkgs.nixlore.dev>
In-Reply-To: <203020@nixpkgs.nixlore.dev>
References: <203020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203020#issuecomment-1377493181
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't post PRs every week on discourse.

there is not any official usage information on the discourse thread; do we need to add some? the latest information I was given was to wait a week before re-requesting a review on discourse. if this is not the case, please let me know how to use that thread.

my only intention was to signal that "this pr is ready for outside review", and simply resolving threads or pushing a new commit does not seem to be enough to get another review.

> I doubt that the package just works on NixOS. It needs to be tested and if it broken we should wrap it in an fhs or come up with something different.

so, I am not a user of this tool, and thus cannot fully exercise all the functionality. what is the correct burden of proof for packaging?

that said, since there are some clear issues called out in safing/portmaster#306 and seems pretty active, I am happy to step back so one of them can drive this forward. this change is formally donated to anybody who wants to pick it up.
