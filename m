From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.detectron2: init at 0.2.1
Date: Fri, 20 Aug 2021 21:46:32 +0000
Message-ID: <120517.rc693234056@nixpkgs.nixlore.dev>
In-Reply-To: <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev> <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517#discussion_r693234056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    which
> +  ];
> +
> +  propagatedBuildInputs = [
> +    black
> +    cython

I think this is nativeBuildInputs, too.
