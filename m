From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 27 Aug 2021 01:14:08 +0000
Message-ID: <131618.c906847864@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-906847864
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I've had to bump reFind in this PR as a follow-up to the gnu-efi bump.

@andir thank you!

>What exactly did we test when we initially merged this? Nothing?

good question. i merged it, so i try to answer it

@SuperSandro2000 and i just reviewed the changes. @maxeaubrey stated in the PR that they have built it (but on closer inspection not that they tested that it actually works)

it's a PR against staging that rebuilds 5000+ packages, so we can't really test it all before merging. to my knowledge the current workflow is to just merge and see what breaks... (kind of _move fast and break things_ mentality)

i didn't thought much about the impact of this package, also because of the existing positive review and wasn't aware that it could break systemd, refind or the ISO

with this knowledge i would test that particular case with nixos tests. it would help if the package has a maintainer that is aware of the packages impact, but this package has none and even when packages have a maintainer, they are often unresponsive...

@andir do you think we (as a community. does not have to involve you) should discuss this further or is this status acceptable?

>I hope this is all the fallout we will see but I really don't like doing this as part of this work.

that's totally fine. you suggested to add it here. maybe don't do that next time. i'm sorry for the inconveniences!

and thanks again for the work on the systemd package!
