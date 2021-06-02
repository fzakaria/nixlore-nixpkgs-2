From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Wed, 02 Jun 2021 00:28:27 +0000
Message-ID: <123287.rc643570084@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643104145@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643104145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643570084
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +      owner = "letoram";
> +      repo = "openal";
> +      rev = "1c7302c580964fee9ee9e1d89ff56d24f934bdef"; # master
> +      sha256 = "0dcxcnqjkyyqdr2yk84mprvkncy5g172kfs6vc4zrkklsbkr8yi2";
> +    };
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = name;

Fixed
