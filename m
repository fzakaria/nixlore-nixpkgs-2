From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: ensure tests run
Date: Fri, 15 Oct 2021 16:52:26 +0000
Message-ID: <138034.c944449684@nixpkgs.nixlore.dev>
In-Reply-To: <138034@nixpkgs.nixlore.dev>
References: <138034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138034#issuecomment-944449684
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there really no way to run the tests without adding runtime dependencies? That seems like a terrible design of the swtpm test suite to me.

I think adding it to `checkInputs` doesn't add them to the final derivation.

So the dependencies are necessary to build the package, not to run it.

But I may be wrong here.
