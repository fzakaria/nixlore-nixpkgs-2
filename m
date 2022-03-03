From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Thu, 03 Mar 2022 14:10:01 +0000
Message-ID: <161344.c1058078795@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#issuecomment-1058078795
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the quick fix. Bisecting the failure of `ocaml-ng.ocamlPackages_4_07.ppx_let` led me here again.

It almost looks like dune2 was somehow available for ppxlib even in a case where it shouldn't have been. I have a PR coming up fixing this, I just need to test it with a couple of other OCaml versions before submitting.
