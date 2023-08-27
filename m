From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Sun, 27 Aug 2023 16:24:06 +0000
Message-ID: <244532.rc1306690606@nixpkgs.nixlore.dev>
In-Reply-To: <244532.rc1302769166@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.rc1302769166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1306690606
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  propagatedBuildInputs = [
> +    cython
> +    setuptools
> +    wheel

Done + I fix unittest discover
