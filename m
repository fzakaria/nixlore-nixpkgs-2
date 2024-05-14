From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Macaulay2
Date: Tue, 14 May 2024 23:21:44 +0000
Message-ID: <186823.c2111316995@nixpkgs.nixlore.dev>
In-Reply-To: <186823@nixpkgs.nixlore.dev>
References: <186823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186823#issuecomment-2111316995
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this building a M2 binary now in a reasonable way, including several required sub-packages that are not in nixpkgs.  The `dlopen` command still fails but I disabled documentation so that the build can complete. I think the next step is to figure out some basic tests, but it is already worth trying out if you need Macaulay2 on NixOS.
