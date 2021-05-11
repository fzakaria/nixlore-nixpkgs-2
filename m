From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: remove unnecessary python dependency
Date: Tue, 11 May 2021 22:10:07 +0000
Message-ID: <122623.c839222772@nixpkgs.nixlore.dev>
In-Reply-To: <122623@nixpkgs.nixlore.dev>
References: <122623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122623#issuecomment-839222772
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 122623` at [9c85535](https://github.com/NixOS/nixpkgs/commit/9c85535bc7d560d9180bebb33e6474d5ddb90953) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 10 packages marked as broken and skipped:
> 2 packages failed to build:
> 
>     * [python38Packages.imgaug](https://gist.github.com/538aae990179b796dddf94cc9bde373d)
> 
>     * [python39Packages.imgaug](https://gist.github.com/84eae9a3a6b734af5256a2727a5b6b0b)
> 
> 
> 34 packages skipped due to time constraints:
> 37 packages built successfully:

The two failed imgaug builds appear to predate this update.
See: https://hydra.nixos.org/eval/1669163?filter=imgaug&compare=1668891&full=
