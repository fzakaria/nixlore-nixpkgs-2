From: "derekcollison" <derekcollison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nats-server: 2.7.2 -> 2.7.4
Date: Sat, 12 Mar 2022 22:21:30 +0000
Message-ID: <163887.c1065975230@nixpkgs.nixlore.dev>
In-Reply-To: <163887@nixpkgs.nixlore.dev>
References: <163887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163887#issuecomment-1065975230
X-GitHub-Login: derekcollison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We had a bit of a debate with the pkg folks about patching etc. We do not support in any fashion a server that has been patched like you do for the nix pkgs.

Of course you do whatever you want to do, but we simply have to advise folks to no longer use the nix pkgs accept for the ones that take the complete code base.

To answer your question however I believe for the nats server and the CVE you are speaking about those changes are here.

https://github.com/nats-io/nats-server/commit/b4128693ed61aa0c32179af07677bcf1d8301dcd
https://github.com/nats-io/nats-server/commit/818c2c7a7e258414e4007618a64ce955b7eeb761
