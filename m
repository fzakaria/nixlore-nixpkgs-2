From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Tue, 30 Mar 2021 17:27:58 +0000
Message-ID: <99063.rc604295056@nixpkgs.nixlore.dev>
In-Reply-To: <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.patch.c1290daeaa29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r604295056
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://srombauts.github.com/SQLiteCpp";
> +    description = "C++ SQLite3 wrapper";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.jbedo ];

You can add me as a maintainer here.
