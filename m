From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: remove trailing spaces
Date: Tue, 19 Jan 2021 07:33:54 +0000
Message-ID: <109911.rc559964443@nixpkgs.nixlore.dev>
In-Reply-To: <109911.rc559956189@nixpkgs.nixlore.dev>
References: <109911@nixpkgs.nixlore.dev> <109911.rc559956189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109911#discussion_r559964443
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -1445,7 +1445,7 @@ self: {
>         license = stdenv.lib.licenses.bsd3;
>         hydraPlatforms = stdenv.lib.platforms.none;
>         broken = true;
> -     }) {inherit (pkgs) db; inherit (pkgs) dbxml;

This file is ignored by the editorconfig check.
https://github.com/NixOS/nixpkgs/blob/3ffc05e1dba2874cbb30b1ebc0e3dfe531e06249/.editorconfig#L91-L93
