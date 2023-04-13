From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 17:25:37 +0000
Message-ID: <201027.c1507344262@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1507344262
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our non-determinism so far has come from hashing the artifacts alongside the package cache, 

do you mean for mkFlutterApp?

my theory is that that isn't true for the sfk artifacts, but only Material icon fonts aren't deterministic.

I am not sure tho. I had a diffoscope that showed something like this but lost it long ago.
