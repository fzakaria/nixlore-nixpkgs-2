From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.hardened: disable dhcpcd privsep
Date: Sun, 10 Jul 2022 09:26:05 +0000
Message-ID: <180747.c1179691637@nixpkgs.nixlore.dev>
In-Reply-To: <180747@nixpkgs.nixlore.dev>
References: <180747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180747#issuecomment-1179691637
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Once the correct solution is found
> 
> How will we remember this? Maybe create an issue and reference it in a TODO comment?

I think we'll remember because every time somebody tries to use a non-default malloc implementation on the default NixOS install, they'll get an eval failure.  I think that's a lot more visible than any TODO comment, don't you?  There is also an issue, https://github.com/NixOS/nixpkgs/issues/151696.
