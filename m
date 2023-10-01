From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sun, 01 Oct 2023 18:20:28 +0000
Message-ID: <250633.rc1342170151@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1333497984@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1333497984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1342170151
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4845,6 +4845,8 @@ self: super: with self; {
>  
>    hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
>  
> +  horizon-eda = toPythonModule (callPackage ../applications/science/electronics/horizon-eda/module.nix { });

Moved the python module. That's your intention of this suggestion, right?
