From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dune_2: 2.6.2 -> 2.7.0
Date: Fri, 14 Aug 2020 09:28:05 +0000
Message-ID: <95391.c673983829@nixpkgs.nixlore.dev>
In-Reply-To: <95391@nixpkgs.nixlore.dev>
References: <95391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95391#issuecomment-673983829
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an easy fix to get dune 2 for OCaml 4.07. Just raise the version number there: https://github.com/NixOS/nixpkgs/blob/4e7fdca34c4bb94470590f02615e56cee97c2d75/pkgs/top-level/ocaml-packages.nix#L221

You should nonetheless raise the `minimumOCamlVersion` attribute in `dune-private-libs`.
