From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unfs3: mark as broken
Date: Sat, 08 May 2021 20:06:46 +0000
Message-ID: <122228.rc628790957@nixpkgs.nixlore.dev>
In-Reply-To: <122228.patch.11d5ce4d73a5@nixpkgs.nixlore.dev>
References: <122228@nixpkgs.nixlore.dev> <122228.patch.11d5ce4d73a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122228#discussion_r628790957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
> @@ -29,5 +29,8 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.unix;
>      maintainers = [ ];
> +
> +    # https://github.com/unfs3/unfs3/issues/13
> +    broken = true;

might be worthwhile to try to apply https://github.com/unfs3/unfs3/pull/17 as a patch, and  see if it works.

Unfortunate that upstream doesn't seem to be very active
