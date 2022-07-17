From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.apache-airflow: 2.2.4 -> 2.3.3
Date: Sun, 17 Jul 2022 22:54:24 +0000
Message-ID: <181234.rc922905901@nixpkgs.nixlore.dev>
In-Reply-To: <181234.patch.9e87eabe5508@nixpkgs.nixlore.dev>
References: <181234@nixpkgs.nixlore.dev> <181234.patch.9e87eabe5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181234#discussion_r922905901
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -23,9 +24,13 @@ buildPythonPackage rec {
> [...]
> -    sha256 = "0qrsl4ajhi2263i5q1kivp2s3n7naq3byfbsv11rni18skw3i2a6";
> +    sha256 = "sha256-6UATJho3SuIbLktZtFcDrCTWIAh52E+n5adcgl49un0=";
>    };
>  
> +  buildInputs = [
> +    flit-core
> +  ];
> +

```suggestion
```
