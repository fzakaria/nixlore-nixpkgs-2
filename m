From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Thu, 24 Feb 2022 12:23:17 +0000
Message-ID: <161344.c1049806171@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#issuecomment-1049806171
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien we seem to have the same issue as with `checkInputs` with `configurationPhase`. In some packages, even if we have OCaml as a nativeBuildDependency we can't run `ocaml ...` in `configurationPhase`.

Would be interested in the fix you have in mind.
