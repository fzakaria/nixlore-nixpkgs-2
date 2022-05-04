From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Wed, 04 May 2022 00:52:38 +0000
Message-ID: <169193.c1116839404@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1116839404
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT nixos-rebuild used to work on 21.11, but got broken by https://github.com/NixOS/nixpkgs/pull/168418 (a backport!).

That backport is pretty reasonable, it's a CVE after all. Even if it's mostly problematic on Windows, I'm sure some people use the nix package through cygwin or something. Just an all around unfortunate situation.
