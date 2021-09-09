From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl_2_1_8: init at 2.1.8
Date: Thu, 09 Sep 2021 12:55:55 +0000
Message-ID: <137110.rc705303239@nixpkgs.nixlore.dev>
In-Reply-To: <137110.rc704894233@nixpkgs.nixlore.dev>
References: <137110@nixpkgs.nixlore.dev> <137110.rc704894233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137110#discussion_r705303239
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12372,6 +12372,7 @@ with pkgs;
>    sbcl_2_0_9 = callPackage ../development/compilers/sbcl/2.0.9.nix {};
>    sbcl_2_1_1 = callPackage ../development/compilers/sbcl/2.1.1.nix {};
>    sbcl_2_1_2 = callPackage ../development/compilers/sbcl/2.1.2.nix {};
> +  sbcl_2_1_8 = callPackage ../development/compilers/sbcl/2.1.8.nix {};
>    sbcl = sbcl_2_1_2;

Haven't done any sort of testing on `lispPackages` with that sbcl version. As far as I know SBCL 2.1.8 changes some warnings (likely the versions before as well) which tends to break compilation for some packages.

I've done tests with out of tree packages though and those seemed to cause no issues.
