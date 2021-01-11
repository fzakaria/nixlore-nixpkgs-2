From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Mon, 11 Jan 2021 09:30:16 +0000
Message-ID: <108983.rc554915595@nixpkgs.nixlore.dev>
In-Reply-To: <108983.rc554657922@nixpkgs.nixlore.dev>
References: <108983@nixpkgs.nixlore.dev> <108983.rc554657922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983#discussion_r554915595
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -1445,7 +1445,7 @@ self: {
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;
>         broken = true;
> -     }) {inherit (pkgs) db; inherit (pkgs) dbxml;

What do we need to do that the generator uses `mpi` instead of `openmpi`? Or will that happen automatically if the input of derivation is defined as `mpi` instead of `openmpi`?
