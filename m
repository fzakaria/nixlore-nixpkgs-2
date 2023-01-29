From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.airtouch4pyapi: 1.0.5 -> 1.0.8
Date: Sun, 29 Jan 2023 18:57:18 +0000
Message-ID: <213417.rc1090034174@nixpkgs.nixlore.dev>
In-Reply-To: <213417.patch.06a60a56576f@nixpkgs.nixlore.dev>
References: <213417@nixpkgs.nixlore.dev> <213417.patch.06a60a56576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213417#discussion_r1090034174
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airtouch4pyapi/default.nix b/pkgs/development/python-modules/airtouch4pyapi/default.nix
> @@ -8,27 +8,18 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "LonePurpleWolf";
>      repo = pname;
> -    # https://github.com/LonePurpleWolf/airtouch4pyapi/issues/5
> -    rev = "34783888846783c058fe79cec16feda45504f701";
> -    sha256 = "17c7fm72p085pg9msvsfdggbskvm12a6jlb5bw1cndrqsqcrxywx";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
