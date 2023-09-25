From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 25 Sep 2023 16:36:38 +0000
Message-ID: <189950.rc1336140178@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.70b22cc113be@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.70b22cc113be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1336140178
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8587,6 +8587,10 @@ self: super: with self; {
>  
>    pyalgotrade = callPackage ../development/python-modules/pyalgotrade { };
>  
> +  pyalmond = callPackage ../development/python-modules/pyalmond { };

from ofborg: 

    pkgs/development/python-modules/pyalmond: No such file or directory
