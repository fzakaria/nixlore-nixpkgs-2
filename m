From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC962 fails to build using `pkgsStatic`
Date: Tue, 19 Dec 2023 00:50:16 +0000
Message-ID: <250833.c1861924866@nixpkgs.nixlore.dev>
In-Reply-To: <250833@nixpkgs.nixlore.dev>
References: <250833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250833#issuecomment-1861924866
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it seems likely that this is a Hadrian (the GHC build system) bug (particularly in its binary distribution preparation logic). Unfortunately, I've found it very hard to debug, or even reproduce outside of `nixpkgs`.
