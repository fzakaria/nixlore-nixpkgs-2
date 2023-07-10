From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 07:03:25 +0000
Message-ID: <238378.rc1257810701@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1257585857@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1257585857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1257810701
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hfst-python/default.nix b/pkgs/development/python-modules/hfst-python/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    icu
> +    hfst
> +  ];
> +
> +  setupPyBuildFlags = [
> +    "--inplace"
> +  ];

Without that, building omorfi fails:
```
checking python module: libhfst... no
configure: error: failed to find required module libhfst
```
