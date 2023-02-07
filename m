From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiohttp: add missing build inputs: setuptools, wheel
Date: Tue, 07 Feb 2023 03:52:58 +0000
Message-ID: <212602.r1286345415@nixpkgs.nixlore.dev>
In-Reply-To: <212602@nixpkgs.nixlore.dev>
References: <212602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212602#pullrequestreview-1286345415
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that this fixes cross-compiling to armv6l-linux. The build still succeeds without `wheel`, but I don't know why it should or shouldn't be included.
