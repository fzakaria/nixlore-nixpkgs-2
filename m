From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: init at 3.1.0
Date: Wed, 01 Feb 2023 00:33:59 +0000
Message-ID: <210180.rc1092628422@nixpkgs.nixlore.dev>
In-Reply-To: <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
References: <210180@nixpkgs.nixlore.dev> <210180.patch.a0577faf056d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210180#discussion_r1092628422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2943,6 +2943,8 @@ self: super: with self; {
>      inherit (pkgs) edlib;
>    };
>  
> +  eduvpn-client = callPackage ../development/python-modules/eduvpn-client { };

This is an end user program so it should not be in pythonPackages.
