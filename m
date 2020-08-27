From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Thu, 27 Aug 2020 16:24:46 +0000
Message-ID: <96315.rc478543655@nixpkgs.nixlore.dev>
In-Reply-To: <96315.rc478540419@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.rc478540419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r478543655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4932,6 +4950,8 @@ in {
>      else
>        callPackage ../development/python-modules/mutagen { };
>  
> +  mutatorMath = callPackage ../development/python-modules/mutatorMath { };

What about the `pname` attribute? Should it be like the attribute name or like in the pypi archive (so `inherit pname` is possible)?
