From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compiller mismatch, bootstrap is leaking into stdenv
Date: Tue, 18 May 2021 16:07:18 +0000
Message-ID: <123467.c843308284@nixpkgs.nixlore.dev>
In-Reply-To: <123467@nixpkgs.nixlore.dev>
References: <123467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123467#issuecomment-843308284
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But can we also agree that an additional stage should be added at some point?

Maybe, but overall I'm not (yet) convinced that they are significant advantages.  And there's some price to pay as well, depending on the way we'd lengthen the bootstrapping process (rewriting libc dependency in gcc wouldn't be nice, so yet another gcc build and thus slowing future stdenv changes like glibc security patches).
