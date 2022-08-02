From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Tue, 02 Aug 2022 22:02:43 +0000
Message-ID: <183973.rc936062875@nixpkgs.nixlore.dev>
In-Reply-To: <183973.rc936034841@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev> <183973.rc936034841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973#discussion_r936062875
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
> @@ -10,24 +11,25 @@
>  # Needed for running tests:
>  , qtbase, xvfb-run
>  
> -, python2, python3Packages
> +, python3
> +, python3Packages

applied with 1234550f536a6f72069004b1cceb80fde3d8ffdc
