From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 12:55:06 +0000
Message-ID: <254359.c1712807045@nixpkgs.nixlore.dev>
In-Reply-To: <254359@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#issuecomment-1712807045
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, it was working when I was using `propagatedBuildInputs` previously and had all the python requirements. 

I however removed these when I made had made a change with wrapping the program and decided to use a regular derivation instead of `buildPythonApplication`. I'd forgotten to readd them after I'd tested with them.

If we want to go further than what the CLI offers than the other PR would likely be a better option otherwise I can just readd propagatedBuildInputs and others I had as part of the derivation previously and it should work again.

From memory there's only 7 or so python packages required that I can readd from my IDEs local history.
