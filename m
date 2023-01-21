From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove empty go vendor hashes
Date: Sat, 21 Jan 2023 23:31:39 +0000
Message-ID: <211962.c1399353663@nixpkgs.nixlore.dev>
In-Reply-To: <211962@nixpkgs.nixlore.dev>
References: <211962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211962#issuecomment-1399353663
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> out of tree setups that don't actively cache that might be broken by this

I wouldn't say uncached empty vendor hashes is a common enough problem that it matters, we can add a rel note and move on.

Also it already has a warning from `go`: `no dependencies to vendor` so we'd only be adding another (slightly louder) warning if we don't error.
