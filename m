From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Fri, 07 Oct 2022 01:16:56 +0000
Message-ID: <194705.rc989593020@nixpkgs.nixlore.dev>
In-Reply-To: <194705.rc989415576@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev> <194705.rc989415576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r989593020
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/extension.nix b/pkgs/test/cuda/cuda-samples/extension.nix
> @@ -14,6 +14,7 @@ final: prev: let
>      # the tag 11.7 does not exists: see https://github.com/NVIDIA/cuda-samples/issues/128
>      # maybe fixed by https://github.com/NVIDIA/cuda-samples/pull/133
>      "11.7" = throw "The tag 11.7 of cuda-samples does not exists (see see https://github.com/NVIDIA/cuda-samples/issues/128)";
> +    "11.8" = throw "The tag 11.8 of cuda-samples does not exists (see see https://github.com/NVIDIA/cuda-samples/issues/128)";

```suggestion
    "11.8" = throw "The tag 11.8 of cuda-samples does not exist (see https://github.com/NVIDIA/cuda-samples/issues/128)";
```
there's also a duplicate "see" here
