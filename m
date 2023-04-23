From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyasn1-modules: 0.2.8 -> 0.3.0, python310Packages.pyasn1: 0.4.8 -> 0.5.0
Date: Sun, 23 Apr 2023 20:59:15 +0000
Message-ID: <227630.rc1174651434@nixpkgs.nixlore.dev>
In-Reply-To: <227630.patch.59e3c779d3e3@nixpkgs.nixlore.dev>
References: <227630@nixpkgs.nixlore.dev> <227630.patch.59e3c779d3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227630#discussion_r1174651434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyasn1-modules/default.nix b/pkgs/development/python-modules/pyasn1-modules/default.nix
> @@ -1,35 +1,43 @@
> [...]
>      description = "A collection of ASN.1-based protocols modules";
> -    homepage = "https://pypi.python.org/pypi/pyasn1-modules";
> +    homepage = "https://github.com/pyasn1/pyasn1-modules";
> +    changelog = "https://github.com/pyasn1/pyasn1-modules/releases/tag/v${version}";
>      license = licenses.bsd3;
> -    platforms = platforms.unix;  # same as pyasn1
> +    maintainers = with maintainers; [ ];
> +    platforms = platforms.unix;

```suggestion
```
default for buildPythonPackage
