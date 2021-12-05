From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers.makePythonWriter: disable flake8 checks for Python 2
Date: Sun, 05 Dec 2021 09:01:09 +0000
Message-ID: <148403.rc762531527@nixpkgs.nixlore.dev>
In-Reply-To: <148403.rc762492479@nixpkgs.nixlore.dev>
References: <148403@nixpkgs.nixlore.dev> <148403.rc762492479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148403#discussion_r762531527
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
> @@ -51,6 +52,8 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabled = !isPy3k;

Done, thx.
