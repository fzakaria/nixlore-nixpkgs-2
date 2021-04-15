From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 15 Apr 2021 19:03:48 +0000
Message-ID: <119555.rc614322195@nixpkgs.nixlore.dev>
In-Reply-To: <119555.r637036445@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev> <119555.r637036445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614322195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smhi/default.nix b/pkgs/development/python-modules/smhi/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pythonImportsCheck = [ "smhi" ];
> +
> +  meta = with lib; {
> +    description = "Python library to control Shelly";
> +    homepage = "https://github.com/joysoftware/pypi_smhi";
> +    changelog = "https://github.com/joysoftware/pypi_smhi/releases/tag/${version}";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ ];

Setting a maintainer is required.
