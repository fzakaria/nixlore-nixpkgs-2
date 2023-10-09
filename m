From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 09 Oct 2023 10:07:11 +0000
Message-ID: <189950.rc1350104163@nixpkgs.nixlore.dev>
In-Reply-To: <189950.rc1337001676@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.rc1337001676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1350104163
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12054,6 +12054,8 @@ with pkgs;
>  
>    pywal = with python3Packages; toPythonApplication pywal;
>  
> +  pywb = callPackage ../tools/misc/pywb {};

bump
