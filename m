From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Minimise accidental users of `minimal-bootstrap` package set
Date: Tue, 25 Jul 2023 01:15:17 +0000
Message-ID: <244966.c1648823806@nixpkgs.nixlore.dev>
In-Reply-To: <244966@nixpkgs.nixlore.dev>
References: <244966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244966#issuecomment-1648823806
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would not like to just put in `pkgs/stdenv` because I have long wanted to separate "bootstrapping" and "the standard environment" as two independent concepts.

Ah, I see.  Okay, sounds good.

My point was that `stdenv` needs to reference the `minimal-bootstrap` result *somehow*, and that we can keep that reference "private" by not having it detour through `all-packages.nix` (or its successor, `pkgs/by-name`, now that the RFC is merged).
