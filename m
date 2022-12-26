From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typing-extensions: 4.3.0 -> 4.4.0
Date: Mon, 26 Dec 2022 12:47:35 +0000
Message-ID: <202239.c1365144773@nixpkgs.nixlore.dev>
In-Reply-To: <202239@nixpkgs.nixlore.dev>
References: <202239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202239#issuecomment-1365144773
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I do want to raise a point not related to the update itself but to ``typing-extensions``'s site-packages.~~
~~When using a package that has this as a propagated input, outside of the nix build environment, it seems that it can't be detected without adding it to ``PYTHONPATH`` and thus causes issues like this: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1056911129~~
~~Would it be possible to have a folder with something like ``__init__.py`` or maybe just a straight link to ``typing_extensions.py``~~
~~I'm not familiar with python, but this is annoying for packages using this and having an import error outside of the nix build environment...~~
This is a problem with ``nix shell``, unrelated.
