From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.starlette: 0.20.4 -> 0.21.0
Date: Fri, 17 Feb 2023 14:31:50 +0000
Message-ID: <193923.rc1109893345@nixpkgs.nixlore.dev>
In-Reply-To: <193923.patch.e25961a12fe7@nixpkgs.nixlore.dev>
References: <193923@nixpkgs.nixlore.dev> <193923.patch.e25961a12fe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193923#discussion_r1109893345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
> @@ -77,6 +77,7 @@ buildPythonPackage rec {
>  
>    disabledTests = [
>      "test_get_custom_response"
> +    "test_warn_duplicate_operation_id"

Those tests are missing a comment why they are disabled
