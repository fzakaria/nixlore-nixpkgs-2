From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.bap: 2.2.0 -> 2.4.0
Date: Fri, 15 Apr 2022 05:19:54 +0000
Message-ID: <167615.c1099863556@nixpkgs.nixlore.dev>
In-Reply-To: <167615@nixpkgs.nixlore.dev>
References: <167615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167615#issuecomment-1099863556
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `FrontC` library won’t build with OCaml < 4.08. Can you please set the `minimalOCamlVersion` attribute accordingly?

Yep, done.  Is there a good way to detect this, with some flags to nixpkgs-review, perhaps?  Or should I be attempting to build each upgraded package at all OCaml versions to see if there are any regressions (and if so, is there an easy way to do that)?

> Also, what about using the default version of LLVM for bap (see the definition of the `ocamlPackages.bap` attribute in `pkgs/top-level/ocaml-packages.nix`)?

Done, and seems to work fine.
