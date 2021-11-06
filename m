From: "nphilou" <nphilou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pydeck: init at 0.7.1
Date: Sat, 06 Nov 2021 11:06:51 +0000
Message-ID: <144854.rc744112755@nixpkgs.nixlore.dev>
In-Reply-To: <144854.rc744111649@nixpkgs.nixlore.dev>
References: <144854@nixpkgs.nixlore.dev> <144854.rc744111649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144854#discussion_r744112755
X-GitHub-Login: nphilou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      jinja2
> +      numpy
> +      traitlets
> +    ];
> +
> +    checkInputs =  [
> +      pytestCheckHook
> +      pytest

Thanks!
