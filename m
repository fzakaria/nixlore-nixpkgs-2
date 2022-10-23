From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 23 Oct 2022 13:40:51 +0000
Message-ID: <196290.c1288115847@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#issuecomment-1288115847
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 rebased! Apologies, just learning now that nixpkgs prefers rebasing/squashing commits during the PR process. Thanks!

@magnetophon I'm still getting to grips with nix packaging. I think to do this, I'd slot a [`fetchzip`](https://nixos.org/manual/nixpkgs/stable/#fetchurl) pointing to `http://stuff.ardour.org/loops/ArdourBundledMedia.zip` somewhere, then put the contents in the correct place during the [install phase](https://nixos.org/manual/nixpkgs/stable/#ssec-install-phase)?
