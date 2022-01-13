From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] ocamlPackages.ppxlib: 0.23.0 -> 0.24.0
Date: Thu, 13 Jan 2022 16:20:26 +0000
Message-ID: <154901.r851937771@nixpkgs.nixlore.dev>
In-Reply-To: <154901@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901#pullrequestreview-851937771
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great as this should allow to then update the version of `ppx_import`, which IIUC fixes the schism issues that we were having in the ppx ecosystem (in particular, it should allow removing the quirks from the `coqPackages.serapi` package and make it compatible with recent OCaml versions).
