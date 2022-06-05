From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: make toPythonApplication pure
Date: Sun, 05 Jun 2022 11:40:06 +0000
Message-ID: <176323.c1146788939@nixpkgs.nixlore.dev>
In-Reply-To: <176323@nixpkgs.nixlore.dev>
References: <176323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176323#issuecomment-1146788939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is you want to get rid of `PYTHONPATH`

Yes.

This would mean we would need to remove it from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L151= and move it to buildInputs?

Edit: I just tried that and it also does not work. I think this is a nix-shell issue which we cannot easily fix.
