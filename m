From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 24 May 2022 09:33:29 +0000
Message-ID: <120479.c1135654236@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1135654236
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The attribute name in `python-packages.nix` and the `pname` should match what it's called on PyPI.

this would imply either renaming or removing the already in nixpkgs existing package, because on pypi manim-community is simply called `manim`... Aha! I have the optimal solution, i guess:

I will fix the naming error with existing manim, which should have actually been called `manimlib` because that's it's name on pypi, and name this one `manim`. This doesn't fix the Problem that development of `manimlib` is continued under the new name `manimgl` and there probably will be no more updates to `manimlib`
