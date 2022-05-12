From: "panayiotis" <panayiotis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Thu, 12 May 2022 17:18:29 +0000
Message-ID: <170828.c1125240399@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1125240399
X-GitHub-Login: panayiotis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the aarch64-darwin system I have access to test 1086 fails...

I have the same issue on aarch64-darwin, test 1086 fails with:
> test 1086...
> 1086: protocol FAILED!
> There was no content at all in the file log/server.input.
> Server glitch? Total curl failure? Returned: 28

When I rm the aforementioned test, the derivation builds.
