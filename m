From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Common Lisp compilation files (fasl) are not being used
Date: Sat, 23 Oct 2021 07:24:27 +0000
Message-ID: <142604.c950109626@nixpkgs.nixlore.dev>
In-Reply-To: <142604@nixpkgs.nixlore.dev>
References: <142604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142604#issuecomment-950109626
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do set this up if you load the package lisp launcher or source the settings file (as `/nix/store/:/nix/store/`), and indeed this requires some care, and naively doing by putting paths into `$ASDF_OUTPUT_TRANSLATIONS` one by one exceeded some limits…
