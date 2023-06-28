From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numpy: run tests correct so that actually fail the build
Date: Wed, 28 Jun 2023 21:51:41 +0000
Message-ID: <240409.c1612153537@nixpkgs.nixlore.dev>
In-Reply-To: <240409@nixpkgs.nixlore.dev>
References: <240409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240409#issuecomment-1612153537
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy<2.0 pins a specific setuptools version

https://github.com/numpy/numpy/blob/v1.25.0/pyproject.toml#L7

with 2.0 it will rely on meson-python.
