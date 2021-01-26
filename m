From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Tue, 26 Jan 2021 19:22:48 +0000
Message-ID: <108983.c767771087@nixpkgs.nixlore.dev>
In-Reply-To: <108983@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#issuecomment-767771087
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was just one of my own packages not in `nixpkgs`.  Actually I think that I'm wrong and MPI support for boost was disable all along, but I shot myself in the foot with Nix's dynamic scoping because there is a package called `mpi` in my package set.

Hence I think everything is fine with this PR and there is nothing to worry about.
