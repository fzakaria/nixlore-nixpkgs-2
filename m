From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use outputDoc = "devdoc" instead of moveToOutput
Date: Wed, 17 Aug 2022 00:30:39 +0000
Message-ID: <187042.c1217306889@nixpkgs.nixlore.dev>
In-Reply-To: <187042@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042#issuecomment-1217306889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I specifically wanted to move just the developer documentation (directories containing `devhelp2` files). Though some packages incorrectly just move everything in `share/doc`. Ideally, we would have the multi-outputs hook handle it. Some of those packages might not currently have anything else in `share/doc` but that can change – e.g. in the past, there was a push to include README and LICENSE in there.
