From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 1.37.0 -> 1.48.0
Date: Wed, 11 May 2022 05:35:12 +0000
Message-ID: <171560.rc869886465@nixpkgs.nixlore.dev>
In-Reply-To: <171560.rc868229743@nixpkgs.nixlore.dev>
References: <171560@nixpkgs.nixlore.dev> <171560.rc868229743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171560#discussion_r869886465
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -48,6 +48,7 @@ buildPythonPackage rec {
>    disabledTests = [
>      # AssertionError: Expected 7 errors, found 9:
>      "test_errors_13_error_definitionuri"
> +    "test_region_configuration"

thanks. Please squash both commits into one and I think this can be merged.
