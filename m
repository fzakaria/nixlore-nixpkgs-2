From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rfcat: init at 1.9.5
Date: Wed, 03 Mar 2021 14:25:23 +0000
Message-ID: <114914.rc586459069@nixpkgs.nixlore.dev>
In-Reply-To: <114914.patch.a35841420fe2@nixpkgs.nixlore.dev>
References: <114914@nixpkgs.nixlore.dev> <114914.patch.a35841420fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114914#discussion_r586459069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    future
> +    ipython
> +    numpy
> +    pyserial
> +    pyusb
> +  ];
> +
> +  fixupPhase = "" + lib.optionalString hostPlatform.isLinux ''

```suggestion
  postInstall = lib.optionalString hostPlatform.isLinux ''
```
