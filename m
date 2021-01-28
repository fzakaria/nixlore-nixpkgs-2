From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: patch #4470 (ETag)
Date: Thu, 28 Jan 2021 13:42:10 +0000
Message-ID: <111005.rc566101765@nixpkgs.nixlore.dev>
In-Reply-To: <111005.patch.f56fa9538dd2@nixpkgs.nixlore.dev>
References: <111005@nixpkgs.nixlore.dev> <111005.patch.f56fa9538dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111005#discussion_r566101765
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -226,6 +226,12 @@ in rec {
>          url = "https://github.com/NixOS/nix/commit/d4870462f8f539adeaa6dca476aff6f1f31e1981.patch";
>          sha256 = "mTvLvuxb2QVybRDgntKMq+b6da/s3YgM/ll2rWBeY/Y=";
>        })
> +      # Fix the ETag bug. PR merged. Remove when updating to >= 20210125
> +      # https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-768331750
> +      (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/NixOS/nix/pull/4470.diff";

```suggestion
        url = "https://github.com/NixOS/nix/commit/c5b42c5a42138329c6d02da0d8a53cb59c6077f4.patch";
```
