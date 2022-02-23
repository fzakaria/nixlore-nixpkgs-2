From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 20:19:23 +0000
Message-ID: <161344.r891596841@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#pullrequestreview-891596841
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me overall. I see that you uncovered a bug where checkinputs don't works correctly with strictDeps, I opened https://github.com/NixOS/nixpkgs/issues/161570 and I have an idea for a fix, but that's for later. I left a few comments, some instances of camlp4 should be moved to nativeBuildInputs (but since camlp4 is restricted to older ocaml releases, you didn't test this)
