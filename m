From: "MaskedBelgian" <MaskedBelgian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Fri, 07 Apr 2023 05:45:34 +0000
Message-ID: <216937.rc1160451953@nixpkgs.nixlore.dev>
In-Reply-To: <216937.rc1160341108@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.rc1160341108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1160451953
X-GitHub-Login: MaskedBelgian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deepl";
> +  version = "1.13.0";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.6";

Probably not, I thought it was good practice.
You're right it doesn't do anything :D
