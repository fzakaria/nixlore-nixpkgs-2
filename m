From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 29 Mar 2022 16:58:53 +0000
Message-ID: <120479.rc837704946@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r924947693@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r924947693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r837704946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-core/default.nix b/pkgs/development/python-modules/openapi-core/default.nix
> @@ -68,6 +68,13 @@ buildPythonPackage rec {
>      "test_string_format_invalid_value"
>      # Needs a fix for new PyYAML
>      "test_django_rest_framework_apiview"
> +    "test_response_validator_path_pattern"

Is this also related to pyyaml or something else?
