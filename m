From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.20.0 -> 2.22.0
Date: Wed, 03 Mar 2021 02:31:31 +0000
Message-ID: <114947.rc586060677@nixpkgs.nixlore.dev>
In-Reply-To: <114947.patch.5a0ba0fa880e@nixpkgs.nixlore.dev>
References: <114947@nixpkgs.nixlore.dev> <114947.patch.5a0ba0fa880e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114947#discussion_r586060677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -9,22 +9,13 @@
> [...]
> -  patches = [
> -    ./findlib.patch
> -    (fetchurl {
> -      name = "CVE-2020-17353.patch";
> -      url = "https://git.savannah.gnu.org/gitweb/?p=lilypond.git;a=commitdiff_plain;h=b84ea4740f3279516905c5db05f4074e777c16ff;hp=b97bd35ac99efd68569327f62f3c8a19511ebe43";
> -      sha256 = "1i79gy3if070rdgj7j6inw532j0f6ya5qc6kgcnlkbx02rqrhr7v";
> -    })
> -  ];

> scm/define-stencil-commands.scm in LilyPond through 2.20.0, and 2.21.x through 2.21.4, when -dsafe is used, lacks restrictions on embedded-ps and embedded-svg, as demonstrated by including dangerous PostScript code.

LGTM.
