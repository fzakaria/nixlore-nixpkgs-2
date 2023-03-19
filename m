From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phoronix-test-suite: the test did not produce a result
Date: Sun, 19 Mar 2023 08:25:37 +0000
Message-ID: <221910.c1475149480@nixpkgs.nixlore.dev>
In-Reply-To: <221910@nixpkgs.nixlore.dev>
References: <221910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221910#issuecomment-1475149480
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you rather download many dependencies, even if you don't need them or have to look up documentation to get specific tests working?

It depends. (How big would a "full" closure be?) However, can't we "get around" this issue by adding all the deps we need to `phoronix-test-suite`, and then having an additional `phoronix-test-suite-minimal` for those who consider that bloat? (I'm a big fan of it-works-out-of-the-box.)
