From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] blas,lapack: amend libblas, libcblas, liblapack, liblapacke for darwin with mkl
Date: Wed, 13 Apr 2022 18:11:01 +0000
Message-ID: <168373.r941368354@nixpkgs.nixlore.dev>
In-Reply-To: <168373@nixpkgs.nixlore.dev>
References: <168373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168373#pullrequestreview-941368354
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This would cause a mass rebuild. I would suggest moving the conditional from the Bash level to the Nix level. If that isn't possible, then this PR needs to target the `staging` branch.
