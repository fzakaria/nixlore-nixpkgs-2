From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 1.37.0 -> 1.48.0
Date: Tue, 10 May 2022 20:08:18 +0000
Message-ID: <171560.rc869638554@nixpkgs.nixlore.dev>
In-Reply-To: <171560.rc868229743@nixpkgs.nixlore.dev>
References: <171560@nixpkgs.nixlore.dev> <171560.rc868229743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171560#discussion_r869638554
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -48,6 +48,7 @@ buildPythonPackage rec {
>    disabledTests = [
>      # AssertionError: Expected 7 errors, found 9:
>      "test_errors_13_error_definitionuri"
> +    "test_region_configuration"

Added a comment
