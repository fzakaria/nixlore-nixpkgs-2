From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Mon, 04 Sep 2023 08:05:31 +0000
Message-ID: <253154.c1704803093@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-1704803093
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A good chance to get rid of `format = "flit"`. 

I actually have a half decent pr to that end which I've yet to push. The only major blocker is the list of overrides defined by poetry2nix, which is massive.
