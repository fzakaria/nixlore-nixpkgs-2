From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.robotframework-seleniumlibrary: fix build
Date: Mon, 21 Nov 2022 01:11:17 +0000
Message-ID: <202104.rc1027392554@nixpkgs.nixlore.dev>
In-Reply-To: <202104.patch.6f5527487c59@nixpkgs.nixlore.dev>
References: <202104@nixpkgs.nixlore.dev> <202104.patch.6f5527487c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202104#discussion_r1027392554
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
> @@ -12,17 +24,39 @@ buildPythonPackage rec {
> [...]
> +    "test_log_file_with_index_exist"
> +    "test_opera"
> +    "test_single_method"
> +  ];
>  
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
>      description = "Web testing library for Robot Framework";

```suggestion
    changelog = "https://github.com/robotframework/SeleniumLibrary/releases/tag/v${version}";
    description = "Web testing library for Robot Framework";
```
