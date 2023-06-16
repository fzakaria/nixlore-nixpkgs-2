From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: fix darwin
Date: Fri, 16 Jun 2023 18:17:12 +0000
Message-ID: <238129.rc1232587038@nixpkgs.nixlore.dev>
In-Reply-To: <238129.patch.cfe665eb266e@nixpkgs.nixlore.dev>
References: <238129@nixpkgs.nixlore.dev> <238129.patch.cfe665eb266e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238129#discussion_r1232587038
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -30,8 +30,7 @@ stdenv.mkDerivation rec {
>  
>    inherit testedTargets;
>  
> -  # needs 'transcendentals' executable, which is only on linux

I don't know what this executable is, but tests were failing for me precisely because the targets weren't working. I would expect that to fail the compilation, but apparently not
