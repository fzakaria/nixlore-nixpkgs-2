From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 07 Aug 2023 13:11:11 +0000
Message-ID: <245394.c1667832722@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1667832722
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently, setting it explicitly was the old way of doing it, now replaced by the `<service>.enable` flag. I guess people never noticed the problem because everyone has legacy configs.

Well, then I'd suggest to explicitly deprecate setting the `services` array, so that people migrate. I will take a look at it, probably for the best in the long run anyway.

> Another pain point is the need for all those OAuth IDs and secrets to be set manually, but I guess it would be non-trivial to come up with a safe way of generating them. Maybe this will have to be addressed in a future PR, but at least the documentation should be explicit about that.

Yeah, secret management would definitely push this PR to far. That should be brainstormed separately, I'd rather have this PR go somewhere sooner than later.

In any case, big thanks for helping out with this!
