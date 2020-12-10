From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 0.7.3 -> 0.7.4
Date: Thu, 10 Dec 2020 14:06:38 +0000
Message-ID: <106429.c742542098@nixpkgs.nixlore.dev>
In-Reply-To: <106429@nixpkgs.nixlore.dev>
References: <106429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106429#issuecomment-742542098
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to review this PR myself, but the tests were taking a long time (I'm not 100% sure, but at an initial glance it seemed that it was recompiling the source via ``gcc`` during ``setuptoolsCheckPhase``?). @danieldk maybe you could consider converting to ``pytestCheckHook`` and disabling a few slow tests?
