From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs has (SRI?) hashes that the Nix version in use on travis-ci (2.0.4) can't handle
Date: Mon, 13 Jul 2020 08:43:03 +0000
Message-ID: <89275.c657413618@nixpkgs.nixlore.dev>
In-Reply-To: <89275@nixpkgs.nixlore.dev>
References: <89275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89275#issuecomment-657413618
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the update in question happened there https://github.com/travis-ci/travis-build/pull/1833 and this update broke Cachix substitution, as discussed in the last comments of this PR (there's a workaround too).
