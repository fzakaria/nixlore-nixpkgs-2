From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Thu, 17 Feb 2022 21:07:46 +0000
Message-ID: <160067.c1043444868@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#issuecomment-1043444868
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this `SETUPTOOLS_USE_DISTUTILS="stdlib"` fix also works for the numpy failure, but it seems like it'll be needed for *all* packages that use the numpy distutils. So I'm thinking it would be a better idea to come up with an alternative to https://github.com/NixOS/nixpkgs/blob/97aeab9782a1bb107d4456c6950d6b6630555aff/pkgs/development/python-modules/numpy/numpy-distutils-C++.patch that works with setuptools 60's bundled distutils.
