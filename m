From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.objgraph: 3.5.0 -> 3.6.0
Date: Thu, 20 Jul 2023 06:43:34 +0000
Message-ID: <240527.rc1269002515@nixpkgs.nixlore.dev>
In-Reply-To: <240527.rc1269001316@nixpkgs.nixlore.dev>
References: <240527@nixpkgs.nixlore.dev> <240527.rc1269001316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240527#discussion_r1269002515
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
> @@ -83,10 +84,12 @@ buildPythonPackage rec {
> [...]
>      "test_invalid_cookies"
> +    # Issue with the regex
> +    "test_camera_capture_no_control_URLs"
>    ];
>  
>    meta = with lib; {
> -    changelog = "https://github.com/jaraco/jaraco.abode/blob/${src.rev}/CHANGES.rst";
> +    changelog = "https://github.com/jaraco/jaraco.abode/blob/${version}/CHANGES.rst";

```suggestion
    changelog = "https://github.com/jaraco/jaraco.abode/blob/${src.rev}/NEWS.rst";
```
