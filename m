From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Thu, 06 Jul 2023 01:06:57 +0000
Message-ID: <217428.rc1253803486@nixpkgs.nixlore.dev>
In-Reply-To: <217428.rc1200865428@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.rc1200865428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1253803486
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/ports.nix b/pkgs/development/compilers/emscripten/ports.nix
> @@ -0,0 +1,136 @@
> [...]
> +    sha256 = "sha256-SZ0g9UsM8VcXu2DfF/k9FUa6V7W2f5GPGQk4buWdU4s=";
> +  };
> +  libmodplug  = {
> +    url = "https://github.com/jancc/libmodplug/archive/v11022021.zip";
> +    sha256 = "sha256-hzXN30IocklLty8daZSF5rHQJ4xHKLWzCQP7o0m5Z0s=";
> +  };
> +  libpng  = {
> +    url = "https://github.com/libsdl-org/SDL/archive/release-2.24.0.zip";

I've fixed the duplicate URLs. The src's from nixpkgs cannot be used here, the `url` in this file point to the exact sources that `embuilder.py` requires.
