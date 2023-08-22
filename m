From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mdformat-beautysh: add missing input
Date: Tue, 22 Aug 2023 08:34:47 +0000
Message-ID: <248677.c1687730009@nixpkgs.nixlore.dev>
In-Reply-To: <248677@nixpkgs.nixlore.dev>
References: <248677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248677#issuecomment-1687730009
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that https://github.com/NixOS/nixpkgs/pull/250713 will also fix the Python 3.11 build failure. I don't think `wheel` is needed for this build, because it uses poetry-core (and not setuptools), but I think it's a good idea to enable the tests.
