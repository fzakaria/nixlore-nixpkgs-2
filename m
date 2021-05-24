From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 01:19:25 +0000
Message-ID: <124181.c846669747@nixpkgs.nixlore.dev>
In-Reply-To: <124181@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#issuecomment-846669747
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I'm using this PR with gqrx right now. So the osmosdr / gqrx track seems to work with libsdrplay3 too.

> If there is a need / use-case for v2 too, then yes, we could implemented that too and have the major version in the package name. Would you prefer this as part of this same PR or separately?

If nothing depends on the old version anymore then I would favor leaving the old package out and just having a single sdrplay / soapysdrplay package.

> I also thought about putting sth. like an withSdrplay ? false argument into soapysdr-with-plugins, which one would override to true to include the unfree plugin alongside the other ones, but was unable to implement it - i.d.k. if it's even possible.

That sounds like a reasonable solution. Maybe call it `sdrplaySupport` since that naming convention is used [elsewhere  in nixpkgs](https://github.com/NixOS/nixpkgs/search?p=3&q=support).

> Thanks for your quick response.

No problem, glad to provide input!
