From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Thu, 12 Oct 2023 03:40:36 +0000
Message-ID: <260299.rc1356021555@nixpkgs.nixlore.dev>
In-Reply-To: <260299.rc1356016194@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev> <260299.rc1356016194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#discussion_r1356021555
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/git.nix b/pkgs/development/libraries/rapidjson/git.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doCheck = !stdenv.hostPlatform.isStatic && !stdenv.isDarwin;
> +
> +  meta = with lib; {
> +    description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
> +    homepage = "http://rapidjson.org/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ dotlambda Madouura ];

You're the maintainer of the normal ``rapidjson``, it made sense to add you to this one too because it's for a large part a copy/paste from ``default.nix``.
I can remove you from the maintainers if it bothers you.
