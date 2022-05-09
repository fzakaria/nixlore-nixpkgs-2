From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Mon, 09 May 2022 15:11:21 +0000
Message-ID: <163279.rc868125028@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r868125028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,22 +11,17 @@ stdenv.mkDerivation rec {
> [...]
> -  outputs = [ "out" "dev" ];
> -
> -  makeFlags = [ "PREFIX=$(dev)" "EXEC_PREFIX=$(out)" ];
> -
>    # pkgs/build-support/setup-hooks/compress-man-pages.sh hook fails
>    # to compress symlinked manpages. Avoid compressing manpages until
>    # it's fixed.
>    dontGzipMan = true;

Can you check this?
