From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 19:31:34 +0000
Message-ID: <208625.c1368515984@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1368515984
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An output is needed and the primary phase that is supposed to be used for that is the `installPhase`. Hence, it should fail without an `installPhase`. I agree the communication is not very good here.

`Make` as default is how its always been around. Quite likely if there ever would be a change (and that is not going to happen lightly) then I imagine that `Make` support would be implemented as a setup took.

I want to close this as a `won't fix` but we can give it some time to let others see it.
