From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plantuml: init at 0.3.0
Date: Tue, 19 Jul 2022 06:10:44 +0000
Message-ID: <179334.c1188638938@nixpkgs.nixlore.dev>
In-Reply-To: <179334@nixpkgs.nixlore.dev>
References: <179334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179334#issuecomment-1188638938
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`twine` is not needed, since it is for publishing to PyPI. `wheel` is also not needed, it's not listed in `setup.py`.

And it doesn't look like you are building the docs, so neither is `sphinx` (and `sphinx` should go into `nativeBuildinputs` in that case).
