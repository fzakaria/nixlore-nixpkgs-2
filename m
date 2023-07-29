From: "alberand" <alberand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Sat, 29 Jul 2023 12:51:26 +0000
Message-ID: <233765.c1656723626@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1656723626
X-GitHub-Login: alberand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Release tarballs are not raw sources, instead they are preprocessed by autoconf/libtool... to generate the configure scripts.

Thanks! Sorry to bother, but one more question, is there a way to invoke this preprocessing, so I don't need to modify dependencies and preConfigure? Or if you can point me to documentation/sources where it's happening would also help.

> You may compare the content of the release tarballs and the git checkout to see the difference.

Yes, it differs, I see, thanks! For anyone else wondering on how to get tarball of Nix package: `nix-build "<nixpkgs>" -A xfsprogs.src`
