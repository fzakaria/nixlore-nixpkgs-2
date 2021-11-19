From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 04:00:55 +0000
Message-ID: <146564.rc752847120@nixpkgs.nixlore.dev>
In-Reply-To: <146564.patch.1f18977cfe7f@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev> <146564.patch.1f18977cfe7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#discussion_r752847120
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -56,7 +56,9 @@ let
>    # See build-setupcfg/default.nix for documentation.
>    buildSetupcfg = import ../build-support/build-setupcfg self;
>  
> -  fetchPypi = callPackage ../development/interpreters/python/fetchpypi.nix { };
> +  # fetchPypi -> fetchFromPyPI
> +  fetchPypi = fetchFromPyPI;

maybe we can deprecate this and remove in the (long) future?
