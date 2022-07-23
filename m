From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 10:19:35 +0000
Message-ID: <181963.c1193101419@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193101419
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it's a good idea to distribute the "nightly" version, @akinomyoga? Do you have a plan to update the nightly tag?

There is no single nightly version, but the nightly version is updated for every push to GitHub. If you mean the commit tagged as `nightly` by "*the nightly version*", I wouldn't think that that makes sense because the tag is actually just a dummy for the GitHub release and there is nothing special about that commit. The tag just points to the commit that we have introduced the continuous integration for the nightly builds. Currently, I don't have a plan to recreate the tag at a different commit soon, but I'm not sure for the future.

I am currently thinking about tagging `0.4.0-devel3` in near future, but I currently don't have sufficient time to complete stuff that I would like to finish before the new devel release.
