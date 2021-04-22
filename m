From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Thu, 22 Apr 2021 17:09:03 +0000
Message-ID: <99063.rc618592184@nixpkgs.nixlore.dev>
In-Reply-To: <99063.rc618220886@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.rc618220886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r618592184
X-GitHub-Login: doronbehar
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

Good catch!
