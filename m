From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Thu, 22 Apr 2021 09:06:47 +0000
Message-ID: <99063.rc618220886@nixpkgs.nixlore.dev>
In-Reply-To: <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r618220886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DSQLITECPP_INTERNAL_SQLITE=OFF"
> +    "-DSQLITECPP_BUILD_TESTS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "http://srombauts.github.com/SQLiteCpp";

That homepage is wrong. The correct is https://srombauts.github.io/SQLiteCpp/
