From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Thu, 03 Dec 2020 16:57:18 +0000
Message-ID: <105799.c738137607@nixpkgs.nixlore.dev>
In-Reply-To: <105799@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#issuecomment-738137607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I was working on pyobjc I needed the two commits below to to build some things. I am not sure we should backport such major change to a stable version. Big Sur has probably more bugs and telling them to use the unstable channel until 21.XX is out is probably less hassle.

https://github.com/NixOS/nixpkgs/pull/102306/commits/79f3fa30a07efd72a4c3f2cac2fce4f9e2350c91
https://github.com/NixOS/nixpkgs/pull/102306/commits/0cc95f6b1937383118507c6ae549d210f96cea75
