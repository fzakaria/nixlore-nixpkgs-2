From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.caqti: 1.7.0 -> 1.8.0
Date: Thu, 21 Apr 2022 20:13:58 +0000
Message-ID: <169576.rc855558921@nixpkgs.nixlore.dev>
In-Reply-To: <169576.rc855439303@nixpkgs.nixlore.dev>
References: <169576@nixpkgs.nixlore.dev> <169576.rc855439303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169576#discussion_r855558921
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcotest/default.nix b/pkgs/development/ocaml-modules/alcotest/default.nix
> @@ -1,18 +1,20 @@
>  { lib, buildDunePackage, fetchurl
> -, astring, cmdliner, fmt, uuidm, re, stdlib-shims, uutf
> +, astring, cmdliner, fmt, uuidm, re, stdlib-shims, uutf, ocaml-syntax-shims

Oh, sorry, you're right.  I was confused by GitHub's diff highlighting.  (More saturated background for words added on a line, but not for a completely-new line.  Weird.)
