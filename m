From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Thu, 17 Feb 2022 21:19:28 +0000
Message-ID: <160067.c1043459113@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#issuecomment-1043459113
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it occurs to me that what's happening is setuptools 60 going back to a bundled distutils means it's using a distutils without https://github.com/NixOS/nixpkgs/blob/97aeab9782a1bb107d4456c6950d6b6630555aff/pkgs/development/interpreters/python/cpython/3.7/python-3.x-distutils-C++.patch
