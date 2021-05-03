From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Mon, 03 May 2021 05:05:10 +0000
Message-ID: <121532.c831021046@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-831021046
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, totally get it. I've always found the community pretty professional in handling "well, the current way has issues" sort of problems. And part of it is probably that I should actually sit in IRC too since bouncing ideas will help making the most effective dent in improving things anyway... :-)

One of the weird things I see though is that the old way actually gets used to hack on new features - I noticed that #106574 used something derived from make-disk-image. I think we're caught in a weird spot with having awesome tooling that lots of people want to improve but also needing to deal with cutting down tech debt and crufty interfaces like this one. But, yeah, maybe this is just a sign, as you may have implied, that we just need to RFC a "unified" way to approach making things like make-sd-image and make-disk-image cooperate.
