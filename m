From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ipykernel: 6.25.2 -> 6.27.1
Date: Tue, 12 Sep 2023 14:10:32 +0000
Message-ID: <254751.c1715804318@nixpkgs.nixlore.dev>
In-Reply-To: <254751@nixpkgs.nixlore.dev>
References: <254751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254751#issuecomment-1715804318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, but `ipykernel.tests` fails to build because of the following deprecation warnings:
`DeprecationWarning: pkg_resources is deprecated as an API`

I think that this is due to `ipython` itself...
