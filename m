From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: enable optimizations unconditionally and build with mtune=generic
Date: Mon, 13 Mar 2023 14:43:48 +0000
Message-ID: <220838.rc1134076187@nixpkgs.nixlore.dev>
In-Reply-To: <220838.rc1133904380@nixpkgs.nixlore.dev>
References: <220838@nixpkgs.nixlore.dev> <220838.rc1133904380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220838#discussion_r1134076187
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -5,10 +5,6 @@
>  , perl
>  , llvmPackages
>  , precision ? "double"
> -, enableAvx ? stdenv.hostPlatform.avxSupport

Yeah ofc is that rebuilding everything as it will also set `-march=whatever`. I was just trying to explain how those support flags are set.
