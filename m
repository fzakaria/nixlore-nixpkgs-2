From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpt-rp1-py: Add setuptools to propagatedBuildInput
Date: Mon, 29 Mar 2021 08:00:18 +0000
Message-ID: <117915.rc603085399@nixpkgs.nixlore.dev>
In-Reply-To: <117915.rc603081942@nixpkgs.nixlore.dev>
References: <117915@nixpkgs.nixlore.dev> <117915.rc603081942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117915#discussion_r603085399
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dpt-rp1-py/default.nix b/pkgs/tools/misc/dpt-rp1-py/default.nix
> @@ -19,6 +19,7 @@ python3Packages.buildPythonApplication rec {
>      pbkdf2
>      pyyaml
>      requests
> +    setuptools
>      tqdm
>      urllib3
>      zeroconf

Sure, although this would not have detected the problem (the build still succeeds without `setuptools`)
