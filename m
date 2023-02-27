From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Mon, 27 Feb 2023 06:19:58 +0000
Message-ID: <217517.rc1118324970@nixpkgs.nixlore.dev>
In-Reply-To: <217517.rc1113798641@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.rc1113798641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1118324970
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cffi
> +    six
> +  ] ++ (with rPackages; [
> +    reticulate
> +  ]);
> +
> +  nativeCheckInputs = [
> +    pytest

@dotlambda Any other ideas? I've tried a few other things but I keep coming back to this solution.
