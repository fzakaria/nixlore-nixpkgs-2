From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Wed, 02 Mar 2022 03:11:41 +0000
Message-ID: <157087.rc817312908@nixpkgs.nixlore.dev>
In-Reply-To: <157087.rc816761162@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.rc816761162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r817312908
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alglib/default.nix b/pkgs/development/libraries/alglib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  patches = [
> +    ./patch-alglib-CMakeLists.patch
> +  ];
> +
> +  meta = with lib; {
> +    description = "ALGLIB is a cross-platform numerical analysis and data processing library.";
> +    homepage = http://www.alglib.net/;

Done
