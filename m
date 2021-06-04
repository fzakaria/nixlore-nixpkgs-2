From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] home-assistant: 2021.5.5 -> 2021.6.3
Date: Fri, 04 Jun 2021 08:35:39 +0000
Message-ID: <125445.rc645395035@nixpkgs.nixlore.dev>
In-Reply-To: <125445.patch.5113edee2343@nixpkgs.nixlore.dev>
References: <125445@nixpkgs.nixlore.dev> <125445.patch.5113edee2343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125445#discussion_r645395035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6226,8 +6234,6 @@ in {
>  
>    pyro-ppl = callPackage ../development/python-modules/pyro-ppl { };
>  
> -  pyroon = callPackage ../development/python-modules/pyroon { };

This should get an alias, too.
