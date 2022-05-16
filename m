From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: etc
Date: Mon, 16 May 2022 12:06:56 +0000
Message-ID: <173112.c1127587105@nixpkgs.nixlore.dev>
In-Reply-To: <173112@nixpkgs.nixlore.dev>
References: <173112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173112#issuecomment-1127587105
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it mean I should remove `findlib` from `propagatedNativeBuildInputs`  and `camlp5`, `num` and `zarith` from `propagatedBuildInputs` in `coq` derivation, and move it to (respectively) `nativeBuildInputs` and `buildInputs` in `mkCoqDerivation`?
