From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps-mpi: Use a generic extraBuildInputs instead of withMpi
Date: Wed, 21 Jun 2023 09:43:29 +0000
Message-ID: <238771.r1490298117@nixpkgs.nixlore.dev>
In-Reply-To: <238771@nixpkgs.nixlore.dev>
References: <238771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238771#pullrequestreview-1490298117
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If you like this solution, then I am okay with it.

We (@sheepforce and me) have been thinking about how to deal with MPI packages for a while. The pattern that appeared most practical to us, is `withMpi`, `propagatedBuildInputs`, and `passthru.mpi`, and we have started using it in a bunch of packages. However, that does not mean, that it is the only answer. Since we do not have a well unified way in nix/nixpkgs to define and discover package options, there is room for creativity here.

Reviewed-by: markuskowa <markuskowa@users.noreply.github.com>
