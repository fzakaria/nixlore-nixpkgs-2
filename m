From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Fri, 07 Aug 2020 16:07:33 +0000
Message-ID: <94849.rc467133339@nixpkgs.nixlore.dev>
In-Reply-To: <94849.patch.9e0b75eaf746@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev> <94849.patch.9e0b75eaf746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#discussion_r467133339
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -1,26 +1,42 @@
> [...]
>      owner = "apache";
>      repo = "parquet-testing";
>      rev = "bcd9ebcf9204a346df47204fe21b85c8d0498816";
>      sha256 = "0m16pqzbvxiaradq088q5ai6fwnz9srbap996397znwppvva479b";
>    };
>  
> +  static-utf8proc-patch = fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/apache/arrow/pull/7818.diff";

Preferably should reference commit id's, they should have a lesser chance to go stale.
