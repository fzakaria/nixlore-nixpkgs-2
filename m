From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Fri, 26 Mar 2021 16:54:29 +0000
Message-ID: <117593.rc602449170@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.7686edc5ae72@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.7686edc5ae72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r602449170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5862,8 +5862,6 @@ in
>  
>    kdbg = libsForQt5.callPackage ../development/tools/misc/kdbg { };
>  
> -  kippo = callPackage ../servers/kippo { };

We should add an alias for the package.
