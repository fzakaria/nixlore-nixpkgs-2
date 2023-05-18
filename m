From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysam: 0.20.0 -> 0.21.0
Date: Thu, 18 May 2023 17:07:11 +0000
Message-ID: <232583.rc1198069310@nixpkgs.nixlore.dev>
In-Reply-To: <232583.rc1197836939@nixpkgs.nixlore.dev>
References: <232583@nixpkgs.nixlore.dev> <232583.rc1197836939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232583#discussion_r1198069310
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -8,35 +8,36 @@
> [...]
>  
>    # Fetching from GitHub instead of PyPi cause the 0.13 src release on PyPi is
>    # missing some files which cause test failures.
>    # Tracked at: https://github.com/pysam-developers/pysam/issues/616
>    src = fetchFromGitHub {
>      owner = "pysam-developers";
> -    repo = "pysam";
> -    rev = "refs/tags/v${version}";

Changed as requested
