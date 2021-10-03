From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sun, 03 Oct 2021 12:18:31 +0000
Message-ID: <140364.rc720820053@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r720820053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -11,8 +15,8 @@ assert (stdenv.isDarwin && stdenv.isx86_64);
>  let cpuName = stdenv.hostPlatform.parsed.cpu.name;
>      result = stdenv.mkDerivation {
>    name = if sourcePerArch.packageType == "jdk"
> -    then "adoptopenjdk-${sourcePerArch.vmType}-bin-${sourcePerArch.${cpuName}.version}"
> -    else "adoptopenjdk-${sourcePerArch.packageType}-${sourcePerArch.vmType}-bin-${sourcePerArch.${cpuName}.version}";
> +         then "${name-prefix}-bin-${sourcePerArch.${cpuName}.version}"

The formatting before was correct.
