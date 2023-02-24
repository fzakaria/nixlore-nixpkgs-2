From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnn: init 8.8.0; rewrite to assist maintainability
Date: Fri, 24 Feb 2023 22:36:24 +0000
Message-ID: <217363.rc1117759901@nixpkgs.nixlore.dev>
In-Reply-To: <217363.patch.510e2ccd97f7@nixpkgs.nixlore.dev>
References: <217363@nixpkgs.nixlore.dev> <217363.patch.510e2ccd97f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217363#discussion_r1117759901
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/releases.nix b/pkgs/development/libraries/science/math/cudnn/releases.nix
> @@ -0,0 +1,194 @@
> +[
> +  {
> +    version = "7.4.2.24";
> +    minCudaVersion = "10.0";
> +    maxCudaVersion = "10.0";
> +    url = "https =//developer.download.nvidia.com/compute/redist/cudnn/v7.4.2/cudnn-10.0-linux-x64-v7.4.2.24.tgz";
> +    hash = "sha256-Lt/IagK1DRfojEeJVaMy5qHoF05+U6NFi06lH68C2qM="
> +    ;

```suggestion
    hash = "sha256-Lt/IagK1DRfojEeJVaMy5qHoF05+U6NFi06lH68C2qM=";
```
applies to the other entries as well
