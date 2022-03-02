From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 02 Mar 2022 07:37:26 +0000
Message-ID: <161344.c1056469152@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#issuecomment-1056469152
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to reproduce the error on with `ocaml-ng.ocamlPackages_4_07.ppx_let` but all I'm seeing is that `ppxlib`  needs dune 2 for version `0.8.1`. Is this what you are seeing as well @vbgl @symphorien ?

Also, I asked in the followup PR if any of you know a good command to build all/most packages across ocaml versions so that I can catch these earlier.
