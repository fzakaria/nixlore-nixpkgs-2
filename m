From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyzbar: init at 0.1.9
Date: Wed, 23 Mar 2022 03:16:43 +0000
Message-ID: <164944.rc832810211@nixpkgs.nixlore.dev>
In-Reply-To: <164944.patch.e56a280abda6@nixpkgs.nixlore.dev>
References: <164944@nixpkgs.nixlore.dev> <164944.patch.e56a280abda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164944#discussion_r832810211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzbar/default.nix b/pkgs/development/python-modules/pyzbar/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "test_found_non_windows"
> +    "test_not_found_non_windows"
> +  ];
> +
> +  pythonImportsCheck = [ "pyzbar" ];
> +
> +  meta = with lib; {
> +    description = "Read one-dimensional barcodes and QR codes from Python 2 and 3 using the zbar library.";

```suggestion
    description = "Read one-dimensional barcodes and QR codes from Python using the zbar library.";
```
