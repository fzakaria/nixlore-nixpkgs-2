From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 14:12:26 +0000
Message-ID: <245509.rc1281968024@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1281936062@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1281936062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281968024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -77,6 +77,7 @@ mapAliases ({
>    coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
>    cozy = throw "cozy was removed because it was not actually https://pypi.org/project/Cozy/."; # added 2022-01-14
>    cryptography_vectors = "cryptography_vectors is no longer exposed in python*Packages because it is used for testing cryptography only."; # Added 2022-03-23
> +  d2to1 = throw "d2to1 is archived and no longer works with setuptools v68"; # added 2023-07-30

no, not really but it would be something to reduce the size of this PR making it easier to review
