From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-libvirt: 0.6.1.4.2017-11-08-unstable -> 0.6.1.5
Date: Wed, 04 Nov 2020 02:02:59 +0000
Message-ID: <102533.c721470163@nixpkgs.nixlore.dev>
In-Reply-To: <102533@nixpkgs.nixlore.dev>
References: <102533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102533#issuecomment-721470163
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems fix for `virt-top` with `ocaml-libvirt-0.6.1.5` was committed immediately after release of the `virt-top` latest version: http://git.annexia.org/?p=virt-top.git;a=summary
I included it as a patch for `virt-top` - hope it's OK to do this in this PR as it is related.

Another small change for `ocaml-libvirt`: made use of `autoreconfHook` which I guess is preferred.

> What about using the sources from there: https://libvirt.org/sources/ocaml/ocaml-libvirt-0.6.1.5.tar.gz?

I'm fairly new to contributing to nixpkgs, so I don't know - whatever is usually preferred (is there some policy on using git vs tarballs, or Github/Gitlab vs project websites?) Normally I prefer Github/Gitlab for any sources because they are less likely to go down or change domain or other part of URL.
