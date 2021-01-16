From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.check-manifest,pythonPackages.swaglyrics: Fix dependencies; botan: fix compilation on darwin
Date: Sat, 16 Jan 2021 16:49:16 +0000
Message-ID: <109539.rc558958966@nixpkgs.nixlore.dev>
In-Reply-To: <109539.rc558945448@nixpkgs.nixlore.dev>
References: <109539@nixpkgs.nixlore.dev> <109539.rc558945448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109539#discussion_r558958966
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

Just give me a minute I'll have the PR done in a few minutes
