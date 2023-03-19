From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: re-establish alphabetical order at top-level
Date: Sun, 19 Mar 2023 18:47:16 +0000
Message-ID: <222055.c1475358541@nixpkgs.nixlore.dev>
In-Reply-To: <222055@nixpkgs.nixlore.dev>
References: <222055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222055#issuecomment-1475358541
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! It looks like some packages are still out of order before "L":

Package list
- callipyge
- callipyge
- carton
- carton-git
- carton-lwt
- class_group_vdf
- ctypes
- ctypes_stubs_js
- dnssec
- extlib-1-7-9
- ff-pbt
- ff-sig
- frontc
- gettext-camomile
- gettext-stub
- google-drive-ocamlfuse
- hol_light
- http-mirage-client
- janeStreet_0_9_0
- jsonrpc

... list continues

based on this report I made with grep / cut / sort:
https://www.diffchecker.com/Vwq7yuLQ/

But I assume that's because they were all listed after `lwt` in the current file!
