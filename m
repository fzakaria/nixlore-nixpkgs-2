From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phoronix-test-suite: the test did not produce a result
Date: Sat, 18 Mar 2023 23:04:23 +0000
Message-ID: <221910.c1475024953@nixpkgs.nixlore.dev>
In-Reply-To: <221910@nixpkgs.nixlore.dev>
References: <221910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221910#issuecomment-1475024953
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>In phoronix-test-suite at least the test unigine-heaven fails, probably others too.

Yes, many tests fail. Often because they need additional dependencies. I don't think it's a good idea to add many dependencies, so every test works.

Instead, i think it would make sense to document how to run tests that need specific dependencies.

What do you think?

Would you rather download many dependencies, even if you don't need them or have to look up documentation to get specific tests working?
