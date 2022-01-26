From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_libvirt: fix build by bringing pre/post phases in
Date: Wed, 26 Jan 2022 10:15:18 +0000
Message-ID: <156825.c1022055739@nixpkgs.nixlore.dev>
In-Reply-To: <156825@nixpkgs.nixlore.dev>
References: <156825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156825#issuecomment-1022055739
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can’t this clean-up be done in the `master` branch?
> 
> If you run `mkdir -p $OCAMLFIND_DESTDIR/stublibs` instead of setting `createFindlibDestdir`, you’ll also fix the install location of `dllmllibvirt.so` (for bytecode users).

Done both. Rebased against `master`. And forgot to rebase against merge-base /o\\. Apologies for the review spam.
