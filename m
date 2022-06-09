From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pypy3Packages.bootstrapped-pip: fix build
Date: Thu, 09 Jun 2022 08:53:02 +0000
Message-ID: <176963.c1150852601@nixpkgs.nixlore.dev>
In-Reply-To: <176963@nixpkgs.nixlore.dev>
References: <176963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176963#issuecomment-1150852601
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could not do a PEP517/518/pyproject/toml installation at least not during bootstrapping. This is going to be the new default.

Switching to the new installation model will hopefully also resolve this issue.

Until then this workaround seems reasonable to me. Maybe just include it in the next round of python-bumps.
