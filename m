From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.check-manifest,pythonPackages.swaglyrics: Fix dependencies; botan: fix compilation on darwin
Date: Sat, 16 Jan 2021 16:48:10 +0000
Message-ID: <109539.rc558958489@nixpkgs.nixlore.dev>
In-Reply-To: <109539.rc558945448@nixpkgs.nixlore.dev>
References: <109539@nixpkgs.nixlore.dev> <109539.rc558945448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109539#discussion_r558958489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufoprocessor/default.nix b/pkgs/development/python-modules/ufoprocessor/default.nix
> @@ -26,6 +26,10 @@ buildPythonPackage rec {
>      mutatormath
>    ];
>  
> +  # no tests

It printed to the log that zero tests where run and I am just cleaning that up. Nothing else. If you don't feel like getting the tests working I just update the comment.
