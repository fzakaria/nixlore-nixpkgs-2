From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross bootstrap tools have broken stackprotector support
Date: Wed, 13 Oct 2021 22:09:21 +0000
Message-ID: <113977.c942757804@nixpkgs.nixlore.dev>
In-Reply-To: <113977@nixpkgs.nixlore.dev>
References: <113977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113977#issuecomment-942757804
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since this compiler is only used to compile stage4 I'd say this change is fine.

This compiler /is/ stage4, and is exposed as stdenv.cc.

Realistically, I think we have bigger fish to fry w.r.t. the security of nixpkgs. But I'm not a security expert so I'd want some more reassurance here.
