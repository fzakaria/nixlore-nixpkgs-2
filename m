From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Fri, 03 Dec 2021 20:17:02 +0000
Message-ID: <142698.rc762217649@nixpkgs.nixlore.dev>
In-Reply-To: <142698@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762217649
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-xlib/default.nix b/pkgs/development/python-modules/python3-xlib/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +  pname = "python3-xlib";
> +  version = "0.15";
> +  doCheck = false;
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-3EJF865KpZScHREu5HI5Aa3jepZyG6lkXyv6VuWzg/g=";
> +  };
> +}

We already have this package on nixpkgs, please use it instead: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/xlib/default.nix
