From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cpython: drop python 3.5/3.6 logic, patches, packages
Date: Mon, 28 Nov 2022 16:17:57 +0000
Message-ID: <203385.rc1033750580@nixpkgs.nixlore.dev>
In-Reply-To: <203385.patch.243defc46a1f@nixpkgs.nixlore.dev>
References: <203385@nixpkgs.nixlore.dev> <203385.patch.243defc46a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203385#discussion_r1033750580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1096,8 +1096,6 @@ self: super: with self; {
>  
>    backports-cached-property = callPackage ../development/python-modules/backports-cached-property { };
>  
> -  backports_abc = callPackage ../development/python-modules/backports_abc { };

This and most other removed packages are missing aliases entries.
