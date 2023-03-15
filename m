From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Wed, 15 Mar 2023 02:06:05 +0000
Message-ID: <220894.c1469185022@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1469185022
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj I tried to faithfully incorporate your feedback. I'm only calling `recurseIntoAttrs` twice, so it should only add one additional Hydra build for the OCaml 5 package set, unless I messed something up.

Seems good to me. Let's wait for others OCaml maintainers to provide feedback as well. @vbgl @sternenseemann @ulrikstrid @wegank @ncfavier 

@vcunat It's just a single extra package set for OCaml 5.
