From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] various cleanups, pythonPackages.uproot3: 3.14.2 -> 3.14.4, pythonPackages.hstspreload: 2020.12.22 -> 2021.2.1, python39Packages.pandas: fix python 3.9
Date: Sun, 14 Feb 2021 19:00:21 +0000
Message-ID: <113098.rc575849940@nixpkgs.nixlore.dev>
In-Reply-To: <113098.patch.703d23bb904b@nixpkgs.nixlore.dev>
References: <113098@nixpkgs.nixlore.dev> <113098.patch.703d23bb904b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113098#discussion_r575849940
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -54,7 +53,7 @@ buildPythonPackage rec {
>      xlwt
>    ];
>  
> -  checkInputs = [ pytestCheckHook glibcLocales moto hypothesis ];
> +  checkInputs = [ pytestCheckHook glibcLocales hypothesis ];

In #107838, I fixed moto for python39 (because I wanted to fix pandas). Is it actually not necessary for pandas at all?
