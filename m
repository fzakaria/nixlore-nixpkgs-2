From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BAP fails to evaluate
Date: Wed, 09 Dec 2020 07:21:13 +0000
Message-ID: <106365.c741586159@nixpkgs.nixlore.dev>
In-Reply-To: <106365@nixpkgs.nixlore.dev>
References: <106365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106365#issuecomment-741586159
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that [latest version of BAP](https://github.com/BinaryAnalysisPlatform/bap/releases/tag/v2.2.0) works with `core_kernel` at version 0.14, which should soon be available  in `nixpkgs`, allowing to update BAP in nixpkgs and fix the evaluation (and build) of `ocamlPackages.bap`.
