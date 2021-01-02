From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next (with gcc 10, binutils 2.34 and autoconf 2.70)
Date: Sat, 02 Jan 2021 14:16:58 +0000
Message-ID: <107783.c753478780@nixpkgs.nixlore.dev>
In-Reply-To: <107783@nixpkgs.nixlore.dev>
References: <107783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-753478780
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I don't think this line is right.  It changes the top-level
autoconf attribute to buildPackages.autoconf270 -- not an override to a
particular package.

https://github.com/NixOS/nixpkgs/commit/136c0d01d25b030c0d103e989de2d5340904dc51#https://github.com/NixOS/nixpkgs/commit/136c0d01d25b030c0d103e989de2d5340904dc51#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L8575
