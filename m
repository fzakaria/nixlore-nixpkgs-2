From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioasuswrt: init at 1.3.2
Date: Sat, 23 Jan 2021 14:24:59 +0000
Message-ID: <110587.rc563158564@nixpkgs.nixlore.dev>
In-Reply-To: <110587.patch.da5308523e81@nixpkgs.nixlore.dev>
References: <110587@nixpkgs.nixlore.dev> <110587.patch.da5308523e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110587#discussion_r563158564
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioasuswrt/default.nix b/pkgs/development/python-modules/aioasuswrt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # disabledTestFiles = [ "test_regex.py" ]; and variations don't work
> +  pytestFlagsArray = [ "--ignore tests/test_regex.py" ];
> +  pythonImportsCheck = [ "aioasuswrt" ];
> +
> +  meta = with lib; {
> +    description = "Python module for Asuswrt";
> +    homepage = "https://github.com/kennedyshead/aioasuswrt";
> +    license = with licenses; [ gpl2Only ];

That seems incorrect: https://github.com/kennedyshead/aioasuswrt/blob/master/LICENSE.md
