From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Wed, 08 Mar 2023 03:20:52 +0000
Message-ID: <217476.rc1128935240@nixpkgs.nixlore.dev>
In-Reply-To: <217476.patch.02d3d66754a2@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev> <217476.patch.02d3d66754a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#discussion_r1128935240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -12,22 +13,23 @@
> [...]
> -  version = "1.7.0";
> +  version = "1.8.1";
>    src = fetchFromGitHub {
>      owner = "vercel";
>      repo = "turbo";
>      rev = "v${version}";
> -    sha256 = "YTuEv2S3jNV2o7HJML+P6OMazgwgRhUPnd/zaTWfDWs=";
> +    sha256 = "sha256-CkGi7qtFcioQAHeqKkHGrI/iMu8MnlK7IVmCB4AqIfo=";

```suggestion
    hash = "sha256-CkGi7qtFcioQAHeqKkHGrI/iMu8MnlK7IVmCB4AqIfo=";
```
