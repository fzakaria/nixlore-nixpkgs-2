From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:50:19 +0000
Message-ID: <218265.rc1123976317@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123976317
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -1,11 +1,11 @@
>  {
> -  stdenv,
> +  backendStdenv,

why do we need to accept `backendStdenv` here? couldn't we just pull it out of cudatoolkit or libcublas?
