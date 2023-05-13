From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxKernel.kernels: update
Date: Sat, 13 May 2023 11:04:42 +0000
Message-ID: <231352.rc1192965621@nixpkgs.nixlore.dev>
In-Reply-To: <231352.rc1192827606@nixpkgs.nixlore.dev>
References: <231352@nixpkgs.nixlore.dev> <231352.rc1192827606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231352#discussion_r1192965621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -158,7 +158,6 @@ in {
>          kernelPatches.bridge_stp_helper
>          kernelPatches.request_key_helper
>          kernelPatches.fix-em-ice-bonding
> -        kernelPatches.CVE-2023-32233

Pushed a fix that just adds the patch to the hardened kernels. The other kernels are up-to-date and linux-rt (haven't checked their state) uses its own expression.
