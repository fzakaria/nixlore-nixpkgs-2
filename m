From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: enable aarch64-linux platform
Date: Wed, 18 Nov 2020 08:21:26 +0000
Message-ID: <104136.rc525892990@nixpkgs.nixlore.dev>
In-Reply-To: <104136.rc525886347@nixpkgs.nixlore.dev>
References: <104136@nixpkgs.nixlore.dev> <104136.rc525886347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104136#discussion_r525892990
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
> @@ -151,7 +151,7 @@ in with passthru; stdenv.mkDerivation rec {
>      homepage = "http://pypy.org/";
>      description = "Fast, compliant alternative implementation of the Python language (${pythonVersion})";
>      license = licenses.mit;
> -    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> +    platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" "x86_64-darwin" ];

My point being that pypy _doesn't_ just support posix OS', but relies heavily on the underlying ISA
