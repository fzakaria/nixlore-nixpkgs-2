From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:32:40 +0000
Message-ID: <228099.rc1364502915@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.5796bf10747f@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.5796bf10747f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364502915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ots-python/default.nix b/pkgs/development/python-modules/ots-python/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchPypi {
> +    pname = "opentype-sanitizer";
> +    inherit version;
> +    hash = "sha256-S4lmDhZqH+BXqxxrYwOPxI7nPnaOgOG/mCq697FvoGQ=";
> +  };
> +
> +  patches = [
> +    ./0001-use-packaged-ots.patch

Similar to a different comment, use `substituteAll` nix function, and comment something near the patch.
