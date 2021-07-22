From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreaction: init at 4.2.0
Date: Thu, 22 Jul 2021 11:33:41 +0000
Message-ID: <131024.rc674715466@nixpkgs.nixlore.dev>
In-Reply-To: <131024.rc674600661@nixpkgs.nixlore.dev>
References: <131024@nixpkgs.nixlore.dev> <131024.rc674600661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131024#discussion_r674715466
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coreaction/default.nix b/pkgs/applications/misc/coreaction/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "sha256-5qEZNLvbgLoAOXij0wXoVw2iyvytsYZikSJDm6F6ddc=";
> +  };
> +
> +  patches = [
> +    ## Fix Plugin Error: "The shared library was not found." "libbatery.so"
> +    (fetchpatch {
> +      url = "https://gitlab.com/cubocore/coreapps/coreaction/-/commit/1d1307363614a117978723eaad2332e6e8c05b28.patch";
> +      sha256 = "0rs8j54d5zf0m6iwsdfmxqakv63dyb4mfbwl9ghk85ffq95fnsn9";

ok
