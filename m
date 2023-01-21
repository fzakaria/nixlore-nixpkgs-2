From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio depends on <= starlette 0.21.0, but attempts to build with Nixpkgs's 0.23.0
Date: Sat, 21 Jan 2023 05:29:34 +0000
Message-ID: <211707.c1399183717@nixpkgs.nixlore.dev>
In-Reply-To: <211707@nixpkgs.nixlore.dev>
References: <211707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211707#issuecomment-1399183717
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original derivation actually fetches sources from GitHub instead of PyPI.
> I built it like this, and didn’t need to disable any tests - not sure if that’s related?

Often the tests are not available in the distribution bundle from pypi, so that makes sense. Yours is better!
