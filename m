From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Fri, 12 May 2023 09:57:52 +0000
Message-ID: <215158.rc1192167485@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.bc764f454643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1192167485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +  "squeak.cog.spur" = buildVM {
> +    platformDir = "linux64x64";
> +    vmName = "squeak.cog.spur";
> +    scriptName = "squeak";
> +    configureFlagsArray = ''(
> +        CFLAGS="-g -O2 -DNDEBUG -DDEBUGVM=0 -msse2 -DCOGMTVM=0"
> +        TARGET_ARCH="-m64"
> +      )'';

This looks odd
