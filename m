From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kernels refactoring
Date: Fri, 22 Sep 2023 11:26:52 +0000
Message-ID: <256099.rc1334255731@nixpkgs.nixlore.dev>
In-Reply-To: <256099.rc1334249047@nixpkgs.nixlore.dev>
References: <256099@nixpkgs.nixlore.dev> <256099.rc1334249047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256099#discussion_r1334255731
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
> @@ -0,0 +1,38 @@
> +{
> +    "testing": {
> +        "version": "6.6-rc1",
> +        "hash": "02zh3dnikyhhlas9xccia963d4yqmzq0m4b8s10x8mjng3na45hd"

I'm just hoping nix-prefetch-url starts producing SRI hashes eventually...
