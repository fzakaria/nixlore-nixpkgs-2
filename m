From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.bap: 2.2.0 -> 2.4.0
Date: Tue, 12 Apr 2022 20:46:05 +0000
Message-ID: <167615.c1097200530@nixpkgs.nixlore.dev>
In-Reply-To: <167615@nixpkgs.nixlore.dev>
References: <167615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167615#issuecomment-1097200530
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `FrontC` library won’t build with OCaml < 4.08. Can you please set the `minimalOCamlVersion` attribute accordingly?

Also, what about using the default version of LLVM for bap (see the definition of the `ocamlPackages.bap` attribute in `pkgs/top-level/ocaml-packages.nix`)?
