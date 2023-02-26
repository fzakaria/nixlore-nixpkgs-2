From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.notifications-android-tv: init at 1.0.0
Date: Sun, 26 Feb 2023 16:07:50 +0000
Message-ID: <217684.rc1118111714@nixpkgs.nixlore.dev>
In-Reply-To: <217684.rc1114425491@nixpkgs.nixlore.dev>
References: <217684@nixpkgs.nixlore.dev> <217684.rc1114425491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217684#discussion_r1118111714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notifications-android-tv/default.nix b/pkgs/development/python-modules/notifications-android-tv/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-jrKauDkgDyEJOLl25yeGgJDHOirDIPNgQi/z0wVNRD4=";
> +  };
> +
> +  buildInputs = with python3.pkgs; [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

When you use python's callPackage function, which is what happens when you use python-packages.nix, you get your python dependecies via the argument list of your function.
