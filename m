From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napalm: init at 3.3.1
Date: Mon, 24 Jan 2022 16:21:54 +0000
Message-ID: <156094.rc790912331@nixpkgs.nixlore.dev>
In-Reply-To: <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
References: <156094@nixpkgs.nixlore.dev> <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156094#discussion_r790912331
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/napalm/hp-procurve.nix b/pkgs/development/python-modules/napalm/hp-procurve.nix
> @@ -0,0 +1,40 @@
> [...]
> +    setuptools
> +    napalm
> +  ];
> +  propagatedBuildInputs = [
> +    netmiko
> +  ];
> +
> +  doCheck = false;

`pythonImportsCheck` could be used here as well, i think.
