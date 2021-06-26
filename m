From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 16:11:39 +0000
Message-ID: <128166.rc659186494@nixpkgs.nixlore.dev>
In-Reply-To: <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev> <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#discussion_r659186494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  postPatch = ''
> +    # remove custom install
> +    substituteInPlace setup.py \
> +      --replace "'install': PostInstallHook," ""
> +  '';

```suggestion
```
