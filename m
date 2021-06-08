From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.s3fs: 0.5.2 -> 2021.5.0
Date: Tue, 08 Jun 2021 14:30:00 +0000
Message-ID: <126046.rc647499862@nixpkgs.nixlore.dev>
In-Reply-To: <126046.patch.0b963e0fed8c@nixpkgs.nixlore.dev>
References: <126046@nixpkgs.nixlore.dev> <126046.patch.0b963e0fed8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126046#discussion_r647499862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fsspec/default.nix b/pkgs/development/python-modules/fsspec/default.nix
> @@ -43,8 +54,10 @@ buildPythonPackage rec {
>      "test_touch"
>    ];
>  
> +  pythonImportsCheck = [ "" ];

You missed something here.
