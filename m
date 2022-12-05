From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Mon, 05 Dec 2022 22:46:57 +0000
Message-ID: <204686.c1338282978@nixpkgs.nixlore.dev>
In-Reply-To: <204686@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#issuecomment-1338282978
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my main complaint is that "a bit of testing" does not a testing plan make :) (I'm not saying you should single-handedly produce a testing plan, this is more of a comment that it's not clear what sort of rollout plan you'd like to see)

I agree that it is probably a good idea to do some form of testing, but also... this _is_ nixos-unstable. The purest form of smoke testing here would be "running all the NixOS tests that exist and seeing if they pass", which is a good bet to happen in staging-next, and if there are any obvious problems there it's easy to back out. I agree if it escapes into master then it's a bit more annoying to revert but at least we'll have evidence of real problems at that point.

What sort of shape of testing would you be interested in to help build confidence in this change?
