From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml: 3.8.0 -> 3.9.1
Date: Thu, 25 Mar 2021 10:25:58 +0000
Message-ID: <117482.c806534677@nixpkgs.nixlore.dev>
In-Reply-To: <117482@nixpkgs.nixlore.dev>
References: <117482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117482#issuecomment-806534677
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t adhere to the reasoning behind this PR. IMHO it is less complex and more useful to fix #114263 and update jsoo for all versions of OCaml.

Fair enough. I just noticed that upstream has a patch for eliom already, just no new release. Until that happens we can just fetchpatch it and update js_of_ocaml for all versions.
