From: "dustin" <dustin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 26 Jun 2021 18:20:53 +0000
Message-ID: <95903.c869042496@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-869042496
X-GitHub-Login: dustin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be the other way around, using `aarch64-darwin` as system so that by default things are native. Then, fallback to rosetta for things that don't work.

Understood, and I'd like that, but it doesn't work the other way for two different pieces of software I use extensively right now:

* mosh (just completely fails to compile)
* stack (fails to find a usable ghc)

So in the meantime, I just pretend I'm on an x86_64 and try again occasionally.
