From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BAP fails to evaluate
Date: Tue, 08 Dec 2020 17:32:59 +0000
Message-ID: <106365.c740785401@nixpkgs.nixlore.dev>
In-Reply-To: <106365@nixpkgs.nixlore.dev>
References: <106365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106365#issuecomment-740785401
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a build failure. This is an evaluation failure.

If you want BAP from nixpkgs, you have to use OCaml 4.07: `ocaml-ng.ocamlPackages_4_07.bap`.
