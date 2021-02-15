From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 15 Feb 2021 07:47:20 +0000
Message-ID: <105026.c779022583@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-779022583
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash let me know if I should open PRs against your repo going forward, instead of posting links here.

I just want to say thank you for all the hard work you're putting in here! All these fixes really add up.

I want to keep this PR small and only contain the required changes so it can be merged to staging and on to master. I also want to let people test their higher level fixes using hydra. Once we have support in master, we can use regular PRs. Would it make sense to configure a second jobset on hydra to collect and test these higher level fixes? Another option is to open a new PR for the minimal branch for merging, and use this PR and branch for collecting and testing fixes.

> A rebase would be great here to see where we stand after all these cherry-picks.

I'm testing a rebased version currently with some fixes to the code signing setup, and adding signature preservation to `nukeReferences` and `removeReferencesTo`. If it builds `stdenv` I'll push it here. The current state of this PR is preserved as the tag `apple-silicon-4`.
