From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: more update-script cleanups
Date: Fri, 22 Sep 2023 11:33:56 +0000
Message-ID: <256670.rc1334262528@nixpkgs.nixlore.dev>
In-Reply-To: <256670.patch.eadfc7b13133@nixpkgs.nixlore.dev>
References: <256670@nixpkgs.nixlore.dev> <256670.patch.eadfc7b13133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256670#discussion_r1334262528
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/update-mainline.py b/pkgs/os-specific/linux/kernel/update-mainline.py
> @@ -91,7 +91,7 @@ def main():
>  
>          print(message)
>  
> -        all_kernels[branch] = {"version": kernel.version, "hash": get_hash(kernel.link)}
> +        all_kernels[branch] = {"version": kernel.version, "hash": "sha256:" + get_hash(kernel.link)}

why not use sri hashes?
