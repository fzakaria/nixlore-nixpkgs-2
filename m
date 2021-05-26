From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgsMusl.ocamlPackages.ocaml: Disable pie hardening on musl
Date: Wed, 26 May 2021 20:43:08 +0000
Message-ID: <124498.c849104065@nixpkgs.nixlore.dev>
In-Reply-To: <124498@nixpkgs.nixlore.dev>
References: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498#issuecomment-849104065
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI We don't enable pie on non-musl
https://github.com/NixOS/nixpkgs/blob/2ba3a65a7d54264bf387460e6a2cc0f4a9ea70a7/pkgs/stdenv/generic/make-derivation.nix#L112-L120
