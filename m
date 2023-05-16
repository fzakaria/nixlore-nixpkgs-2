From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildNpmPackage: patch npm to work around various roadblocks
Date: Tue, 16 May 2023 00:49:50 +0000
Message-ID: <206477.c1548807929@nixpkgs.nixlore.dev>
In-Reply-To: <206477@nixpkgs.nixlore.dev>
References: <206477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206477#issuecomment-1548807929
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I confirmed this worked as intended for packages with git deps that have install scripts

I also successfully rebuilt all packages that use `buildNpmPackage` from this PR, to confirm there are no regressions

This should be ready for review + merge
