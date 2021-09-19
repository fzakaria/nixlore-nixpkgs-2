From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apycula: init at 0.0.1a9
Date: Sun, 19 Sep 2021 14:46:10 +0000
Message-ID: <138450.rc711755940@nixpkgs.nixlore.dev>
In-Reply-To: <138450.rc711700414@nixpkgs.nixlore.dev>
References: <138450@nixpkgs.nixlore.dev> <138450.rc711700414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138450#discussion_r711755940
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apycula/default.nix b/pkgs/development/python-modules/apycula/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, pandas
> +, pillow
> +, crcmod
> +, openpyxl
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "Apycula";

Fixed.  Thank you for the review!
