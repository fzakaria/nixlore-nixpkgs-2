From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.check-manifest,pythonPackages.swaglyrics: Fix dependencies; botan: fix compilation on darwin
Date: Sat, 16 Jan 2021 16:35:19 +0000
Message-ID: <109539.rc558953760@nixpkgs.nixlore.dev>
In-Reply-To: <109539.rc558945448@nixpkgs.nixlore.dev>
References: <109539@nixpkgs.nixlore.dev> <109539.rc558945448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109539#discussion_r558953760
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufoprocessor/default.nix b/pkgs/development/python-modules/ufoprocessor/default.nix
> @@ -26,6 +26,10 @@ buildPythonPackage rec {
>      mutatormath
>    ];
>  
> +  # no tests

Sure can, wasn't really broken though, was it?
