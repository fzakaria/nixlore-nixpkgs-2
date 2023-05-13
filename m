From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 17:05:14 +0000
Message-ID: <231127.rc1193014407@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193014242@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193014242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193014407
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/common.patch b/pkgs/development/tools/misc/unixbench/common.patch
> @@ -0,0 +1,71 @@
> [...]
> +--- a/UnixBench/Run
> ++++ b/UnixBench/Run
> +@@ -81,23 +81,23 @@ my $longIterCount = 10;
> + my $shortIterCount = 3;
> + 
> + # C compiler to use in compilation tests.
> +-my $cCompiler = 'gcc';
> ++my $cCompiler = 'cc -w';

Don't worry, they are already here:
https://github.com/NixOS/nixpkgs/blob/a8dc1d1888d8eeca36a410cce16e58b30c8695c8/pkgs/development/tools/misc/unixbench/default.nix#L91
