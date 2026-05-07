From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Thu, 07 May 2026 18:55:18 +0000
Message-ID: <253154.c4400153590@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-4400153590
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a bunch of logic in `pkgs/development/interpreters/python/mk-python-derivation.nix` not tied to `format'`

Having now re-read that file and this thread, I don't feel anymore there is a need to go to the length of dropping `format` altogether. 
Still, continuing to remove uses of `format = "setuptools"` in particular, in favor of `format = "pyproject"` or `pyproject = true` does make sense.
