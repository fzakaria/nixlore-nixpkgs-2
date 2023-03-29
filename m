From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.treewide: use dune 3 as default
Date: Wed, 29 Mar 2023 20:08:21 +0000
Message-ID: <223751.c1489236242@nixpkgs.nixlore.dev>
In-Reply-To: <223751@nixpkgs.nixlore.dev>
References: <223751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223751#issuecomment-1489236242
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not add it in build support ?

I thought on deprecate useDune2 here https://github.com/NixOS/nixpkgs/blob/bede0015fdc3850ecfb7225d726b8b32f5fa21aa/pkgs/build-support/ocaml/dune.nix#L6
And put default dune version with args.duneVersion or 3
