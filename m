From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.django-cacheops: update, fix build, refactor to run all tests
Date: Wed, 12 Jul 2023 18:36:10 +0000
Message-ID: <243108.rc1261587002@nixpkgs.nixlore.dev>
In-Reply-To: <243108.rc1261551165@nixpkgs.nixlore.dev>
References: <243108@nixpkgs.nixlore.dev> <243108.rc1261551165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243108#discussion_r1261587002
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1272,6 +1272,8 @@ self: super: with self; {
>  
>    beaker = callPackage ../development/python-modules/beaker { };
>  
> +  before_after = callPackage ../development/python-modules/before_after { };

Fixed
