From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Wed, 22 Mar 2023 11:36:08 +0000
Message-ID: <222524.c1479400171@nixpkgs.nixlore.dev>
In-Reply-To: <222524@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#issuecomment-1479400171
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo this should fix `nix-build --option sandbox true -K -A ocaml-ng.ocamlPackages_latest.gen` from the other PR.
