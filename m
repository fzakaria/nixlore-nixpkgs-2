From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysam: 0.20.0 -> 0.21.0
Date: Thu, 18 May 2023 21:08:47 +0000
Message-ID: <232583.rc1198306189@nixpkgs.nixlore.dev>
In-Reply-To: <232583.patch.880ef65c441e@nixpkgs.nixlore.dev>
References: <232583@nixpkgs.nixlore.dev> <232583.patch.880ef65c441e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232583#discussion_r1198306189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -8,30 +8,33 @@
> [...]
>  
>    # Fetching from GitHub instead of PyPi cause the 0.13 src release on PyPi is
>    # missing some files which cause test failures.
>    # Tracked at: https://github.com/pysam-developers/pysam/issues/616
>    src = fetchFromGitHub {
>      owner = "pysam-developers";
> -    repo = "pysam";
> +    repo = pname;

We shouldn't change this as it is logical not fully correct.
