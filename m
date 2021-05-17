From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyfirmata: init at 1.1.0
Date: Mon, 17 May 2021 17:03:11 +0000
Message-ID: <123386.rc633705817@nixpkgs.nixlore.dev>
In-Reply-To: <123386.patch.4c44ef65c1d5@nixpkgs.nixlore.dev>
References: <123386@nixpkgs.nixlore.dev> <123386.patch.4c44ef65c1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123386#discussion_r633705817
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfirmata/default.nix b/pkgs/development/python-modules/pyfirmata/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "cc180d1b30c85a2bbca62c15fef1b871db048cdcfa80959968356d97bd3ff08e";
> +  };
> +
> +  propagatedBuildInputs = [ pyserial ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.python.org/pypi/pyFirmata";
> +    description = "a Python interface for the Firmata protocol";

```suggestion
    description = "A Python interface for the Firmata protocol";
```
