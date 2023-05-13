From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 17:36:31 +0000
Message-ID: <231127.rc1193017624@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193014242@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193014242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193017624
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

> I think my argument is wrong, after checking `pkgsCross.aarch64-multiplatform.targetPackages.stdenv.cc`. Might still be valid on some exotic platforms, though.

Then we can still correct it when someone posted an issue I think. Dealing with a lot of foreign targets I've never touched seems exhausting.
