From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linuxKernel.kernels: update
Date: Fri, 12 May 2023 22:43:52 +0000
Message-ID: <231352.rc1192844161@nixpkgs.nixlore.dev>
In-Reply-To: <231352.rc1192827606@nixpkgs.nixlore.dev>
References: <231352@nixpkgs.nixlore.dev> <231352.rc1192827606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231352#discussion_r1192844161
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -158,7 +158,6 @@ in {
>          kernelPatches.bridge_stp_helper
>          kernelPatches.request_key_helper
>          kernelPatches.fix-em-ice-bonding
> -        kernelPatches.CVE-2023-32233

Yeah, seems so. :S
