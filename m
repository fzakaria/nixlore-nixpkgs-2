From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litex: init at 2023.04
Date: Mon, 12 Feb 2024 20:35:07 +0000
Message-ID: <237658.rc1486742743@nixpkgs.nixlore.dev>
In-Reply-To: <237658.patch.eac4085915ec@nixpkgs.nixlore.dev>
References: <237658@nixpkgs.nixlore.dev> <237658.patch.eac4085915ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237658#discussion_r1486742743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pythonImportsCheck = [ "pythondata_software_compiler_rt" ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python module containing data files for compiler_rt software (for use with LiteX";
> +    homepage = "https://github.com/litex-hub/pythondata-software-compiler_rt";
> +    license = with licenses; [ ];

```suggestion
    license = licenses.asl20;
```
see https://github.com/litex-hub/pythondata-software-compiler_rt/blob/master/LICENSE
