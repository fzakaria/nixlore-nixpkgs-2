From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sun, 07 Jun 2020 05:15:00 +0000
Message-ID: <89408.rc436325759@nixpkgs.nixlore.dev>
In-Reply-To: <89408.rc436325741@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.rc436325741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436325759
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "libucl";
> +  version = "0.8.1";
> +
> +  nativeBuildInputs = with stdenv.lib;
> +    [ pkgconfig autoreconfHook ] ++
> +    concatLists (

Sorry for not noticing this before.
