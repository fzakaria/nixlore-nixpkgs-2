From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ctypes: 0.17.1 -> 0.18.0
Date: Wed, 10 Mar 2021 12:33:02 +0000
Message-ID: <115290.c795350139@nixpkgs.nixlore.dev>
In-Reply-To: <115290@nixpkgs.nixlore.dev>
References: <115290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115290#issuecomment-795350139
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `ocaml-ng.ocamlPackages_4_04.async_ssl` (removing this legacy package might be an acceptable fix).

Seems like it breaks every package built using dune 1 which depends on `ctypes` due to `bigarray-compat`.
