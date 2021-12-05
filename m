From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 15:03:12 +0000
Message-ID: <142698.rc762574433@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762510144@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762510144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762574433
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygetwindow/default.nix b/pkgs/development/python-modules/pygetwindow/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.0.9";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-F4lDVefSswXNgy1xdwg4QBfBaYqQziT29/vwJC3Qpog=";
> +  };
> +
> +  doCheck = false;

Seems like the objective of the project is to eventually support Linux: https://github.com/asweigart/PyGetWindow/blob/master/src/pygetwindow/__init__.py#L347-L349.

So I would keep it. Besides, we also needs to support macOS.
