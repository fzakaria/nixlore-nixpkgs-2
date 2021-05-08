From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unfs3: mark as broken
Date: Sat, 08 May 2021 21:44:22 +0000
Message-ID: <122228.rc628799973@nixpkgs.nixlore.dev>
In-Reply-To: <122228.rc628790957@nixpkgs.nixlore.dev>
References: <122228@nixpkgs.nixlore.dev> <122228.rc628790957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122228#discussion_r628799973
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

Yea that's fair. The work to unbreak can be done later
