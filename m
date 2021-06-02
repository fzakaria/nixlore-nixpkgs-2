From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Wed, 02 Jun 2021 00:29:32 +0000
Message-ID: <123287.rc643570471@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643103023@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643103023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643570471
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/durden/default.nix b/pkgs/desktops/durden/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-f8uVUCOyQmR8wgnz5245I33n4vBIMKLTal7era9HPg8=";
> +  };
> +
> +  buildInputs = [
> +    arcan
> +    xarcan
> +    copyDesktopItems

Fixed
