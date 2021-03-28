From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 10.1.0 -> 10.2.0
Date: Sun, 28 Mar 2021 18:10:44 +0000
Message-ID: <114367.c808934943@nixpkgs.nixlore.dev>
In-Reply-To: <114367@nixpkgs.nixlore.dev>
References: <114367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114367#issuecomment-808934943
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 8 packages failed to build:
> 
>     * [img2pdf](https://gist.github.com/d78c3e00591e931dee862879a8d5124e)
> 
>     (python38Packages.img2pdf)
> 
>     * [ocrmypdf](https://gist.github.com/82b82195358c72f0ec38071dc3b29cf2)
> 
>     * [pdfarranger](https://gist.github.com/75a675c79c06c02a6f0459ed0dc28478)
> 
>     * [python37Packages.img2pdf](https://gist.github.com/34fa82455b61daa8a0cc176106f12bf0)
> 
>     * [python37Packages.pikepdf](https://gist.github.com/1fc4a808f10e2a886e5ab1c1c912c26c)
> 
>     * [python38Packages.pikepdf](https://gist.github.com/ff3379ba6087b1be7602ed33db920231)
> 
>     * [python39Packages.img2pdf](https://gist.github.com/58a6d397c61d607909460489987cc30d)
> 
>     * [python39Packages.pikepdf](https://gist.github.com/cb1dc6b17229c2968acdf9f446343fde)

From some reason I don't see these jobs at all for aarch64 on Hydra, I suspect they got disabled since the PR was open? Let's cook this in unstable for now.
