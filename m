From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6: darwin / macOS support
Date: Thu, 01 Sep 2022 11:40:54 +0000
Message-ID: <188938.c1234161435@nixpkgs.nixlore.dev>
In-Reply-To: <188938@nixpkgs.nixlore.dev>
References: <188938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188938#issuecomment-1234161435
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @milahu. I'm not sure I understand your comment. Are you saying that you need a MacOS machine to proceed with that work yourself?

I also don't understand what you are saying about cross-compile. The current definition only works for `linux`. It is marked as that in the `supportedPlatforms` and looking at the definition of the derivations, it depends on a lot of linux stuff unconditionally, and there are no bits for example that bring in the darwin frameworks, so I do not think it works at the moment on Darwin alone.

Not sure about the "talk is cheap" comment either. Do you mean that the offer is insincere? Or that I should just do the port myself? I would love to do it myself but I do not have the time, that is why I am offering money instead.
