From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-symlinks-relative: run on all outputs
Date: Tue, 24 Jan 2023 05:31:53 +0000
Message-ID: <212286.c1401417499@nixpkgs.nixlore.dev>
In-Reply-To: <212286@nixpkgs.nixlore.dev>
References: <212286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212286#issuecomment-1401417499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reading the commit, it seems like this makes symlinks in "man" relative in addition to those in "out".
> 
> @Artturin is this in response to any particular issue or RFC? This is a reasonably small change, but it touches a lot of packages. It would be nice to be able to confirm any particular problem is fixed and confirm whether or not this breaks anything.


If you want to know the reason why this hook is useful then read the msg of https://github.com/NixOS/nixpkgs/commit/cb007e69a140eb990ba9b2856a6ca211da653d27

I don't believe this will break anything because the original hook didn't break anything either
