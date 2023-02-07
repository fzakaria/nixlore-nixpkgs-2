From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Tue, 07 Feb 2023 22:21:05 +0000
Message-ID: <214869.c1421544134@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#issuecomment-1421544134
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you trust npm to keep doing the same thing in such a fetcher?
For me the disadvantages of that vs a binary distribution level out, or perhaps tip a bit in favor of adopting the binary, because it's the official method with basically no modifications required and it is pretty much guaranteed to remain buildable whereas a change to npm might cause the fetcher to fail, without a hint as to why, unless you have access to a successfully fetched store path, in which case you wouldn't find out until you lose it or somebody else doesn't have it.

OTOH being able to patch it could prove valuable. In the end we have room for both solutions, just like we have for firefox.
