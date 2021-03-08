From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ctypes: 0.17.1 -> 0.18.0
Date: Mon, 08 Mar 2021 11:34:55 +0000
Message-ID: <115290.c792695071@nixpkgs.nixlore.dev>
In-Reply-To: <115290@nixpkgs.nixlore.dev>
References: <115290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115290#issuecomment-792695071
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break a few things (e.g., ocaml-ng.ocamlPackages_4_07.sodium).

Good, catch, I'll investigate. Previously I only had `torch` on my list, but for OCaml 4.10 and 4.11 it compiles successfully for me.
