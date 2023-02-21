From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nccl: 2.12.10-1 -> 2.16.5-1
Date: Tue, 21 Feb 2023 19:13:01 +0000
Message-ID: <215549.rc1113472001@nixpkgs.nixlore.dev>
In-Reply-To: <215549.patch.3a119621cc53@nixpkgs.nixlore.dev>
References: <215549@nixpkgs.nixlore.dev> <215549.patch.3a119621cc53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215549#discussion_r1113472001
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +  version = "2.16.5-1";
>  
>    src = fetchFromGitHub {
>      owner = "NVIDIA";
>      repo = "nccl";
>      rev = "v${version}";
> -    sha256 = "sha256-QqORzm0gD+QG+P8rId8bQn2oZsxL5YyxCIobUVs85wE=";
> +    sha256 = "sha256-JyhhYKSVIqUKIbC1rCJozPT1IrIyRLGrTjdPjJqsYaU=";

```suggestion
    hash = "sha256-JyhhYKSVIqUKIbC1rCJozPT1IrIyRLGrTjdPjJqsYaU=";
```
