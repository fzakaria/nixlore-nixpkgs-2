From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtimelog: unstable-2020-05-16 -> unstable-2023-10-05 & cleanup
Date: Mon, 09 Oct 2023 20:58:05 +0000
Message-ID: <259395.rc1350781910@nixpkgs.nixlore.dev>
In-Reply-To: <259395.patch.916f15c469d7@nixpkgs.nixlore.dev>
References: <259395@nixpkgs.nixlore.dev> <259395.patch.916f15c469d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259395#discussion_r1350781910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4756,8 +4756,6 @@ self: super: with self; {
>  
>    gtfs-realtime-bindings = callPackage ../development/python-modules/gtfs-realtime-bindings { };
>  
> -  gtimelog = callPackage ../development/python-modules/gtimelog { };

This should get an entry in python-aliases.nix
