From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: build offline documentation
Date: Sun, 08 May 2022 21:47:46 +0000
Message-ID: <172016.c1120492393@nixpkgs.nixlore.dev>
In-Reply-To: <172016@nixpkgs.nixlore.dev>
References: <172016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172016#issuecomment-1120492393
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I stand corrected, I also check `man` output. man-pages is special in many ways, in particular such that everybody knows that they exist.

Anyway, factored `nginx-doc` into separate top-level attribute, so now documentation is both in `nixpkgs.nginx-doc` and `nixpkgs.nginx.doc`. Can't install both, since they conflict.
