From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioasuswrt: init at 1.3.2
Date: Tue, 26 Jan 2021 22:32:20 +0000
Message-ID: <110587.rc564879627@nixpkgs.nixlore.dev>
In-Reply-To: <110587.rc563158564@nixpkgs.nixlore.dev>
References: <110587@nixpkgs.nixlore.dev> <110587.rc563158564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110587#discussion_r564879627
X-GitHub-Login: fabaff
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

Thanks. Fixed now.
