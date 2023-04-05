From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Wed, 05 Apr 2023 23:06:46 +0000
Message-ID: <170215.c1498265570@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1498265570
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased.

Now that #209870 has merged we have proper isolation of the bootstrapFiles' libraries, so I was able to drop the [ugly hack](https://github.com/NixOS/nixpkgs/commit/518353b4b616989dd440cae20298502f245accc9) from this PR.
