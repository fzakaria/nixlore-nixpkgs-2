From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Wed, 22 Feb 2023 18:03:25 +0000
Message-ID: <217684.rc1114733339@nixpkgs.nixlore.dev>
In-Reply-To: <217684.rc1114424546@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.rc1114424546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1114733339
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-jrKauDkgDyEJOLl25yeGgJDHOirDIPNgQi/z0wVNRD4=";
> +  };
> +
> +  buildInputs = with python3.pkgs; [

This didn't work for me originally, but I can't reproduce that now, so I must've messed up somewhere else.
