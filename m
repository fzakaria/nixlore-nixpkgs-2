From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Mon, 03 May 2021 23:43:45 +0000
Message-ID: <121522.c831602435@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#issuecomment-831602435
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would you suggest as a way forward? I'll keep running this PR as my python-language-server since I need Python 3.9 support, so I might be able to spot/debug issues that pop up.

I'm not a dotnet expert either unfortunately, the deps were added in a sort of scattershot way. There was at least one case where I noticed something didn't work at runtime until one was added -- it was a dependency on libicu via openssl.

But, I'd say that if you're actually using it and the basic stuff is working (completion, symbols, hovers, etc.) then it should be good to go (you're on Linux I assume?). It would be good to do a smoketest on MacOS before merging to be safe though.
