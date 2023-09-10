From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Sun, 10 Sep 2023 23:30:56 +0000
Message-ID: <215116.rc1320885576@nixpkgs.nixlore.dev>
In-Reply-To: <215116.rc1101499433@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev> <215116.rc1101499433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1320885576
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iopath/default.nix b/pkgs/development/python-modules/iopath/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "iopath"
> +  ];
> +
> +  meta = with lib; {
> +    description = " A python library that provides common I/O interface across different storage backends. ";

```suggestion
    description = "Common I/O interface across various storage backends";
```
