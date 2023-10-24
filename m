From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Tue, 24 Oct 2023 08:17:10 +0000
Message-ID: <204371.c1776738497@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1776738497
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because it is already implemented via libarchive and we don't need to redevelop it for a 15 (!) minor version old release.

Newer Nix versions are full of regressions, so I'm still running 2.3 and expect to continue doing so until Tvix is production-ready. No work on your part is necessary to port it to 2.3, the code is already written, so I'm not sure what else would satisfy you.

I don't mean to blame the Nix core team here either: 2.3 was an undermaintained mess of a codebase at best in a stable equilibrium of bugs, with little test infrastructure or code hygiene practices, that then got a heap of features and changes piled onto it without real-world exposure. What was shipped as 2.4 simply contained too many previously-unreleased changes at once. The Nix core team is doing their best, and I applaud their efforts. That said, I still consider 2.4 and up essentially beta versions.

> I don't know but I want to get this somewhere because German Internet is slow and downloading less for every nixos-unstable bump would be a pretty great benefit.

This sounds like… opposition to zstd, rather than support for it? Decompression speed is fundamentally at odds with reduced bandwidth use. I'm not sure I understand anyone's motivations here at this point, and could use clarification.
