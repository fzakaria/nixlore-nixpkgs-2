From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mathematica: 13.1.0 -> 13.2.0
Date: Sat, 31 Dec 2022 19:30:54 +0000
Message-ID: <207697.rc1059673874@nixpkgs.nixlore.dev>
In-Reply-To: <207697.patch.d6a592c02e4b@nixpkgs.nixlore.dev>
References: <207697@nixpkgs.nixlore.dev> <207697.patch.d6a592c02e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207697#discussion_r1059673874
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/versions.nix b/pkgs/applications/science/math/mathematica/versions.nix
> @@ -1,6 +1,26 @@
>  { lib, requireFile }:
> 
> +/*
> + * To calculate the hash of an installer, use a command like this:
> + *
> + *   nix --extra-experimental-features nix-command hash file <installer-file>

That worked! Thanks.
