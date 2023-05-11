From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Thu, 11 May 2023 15:45:47 +0000
Message-ID: <230523.c1544234578@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1544234578
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are too messy to automate it. (maybe there are some patterns; not sure)
For one, some tests have a test matrix. Each of these is custom, so it's worth considering to standardize on something like https://github.com/NixOS/nixpkgs/pull/176557 or if that's too magical, come up with some convention at least.

Previously I haven't suggested migrating "other people's" tests because there's a little bit of friction involved, but I think now with the performance improvement, the case is strong enough to start migrating them.

If you or anyone feels like converting some of the non-matrix tests, feel free to convert them. To reduce the friction, add something like [this](https://github.com/NixOS/nixpkgs/pull/231246/files#r1191104932).

EDIT: maybe not without making the case to the community in an RFC.
