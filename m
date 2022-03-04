From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Fri, 04 Mar 2022 23:17:06 +0000
Message-ID: <161997.rc819978019@nixpkgs.nixlore.dev>
In-Reply-To: <161997.rc819977673@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev> <161997.rc819977673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#discussion_r819978019
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -163,60 +141,44 @@ in buildFHSUserEnv rec {
>      xorg.libxshmfence
>      xorg.libXxf86vm
>      libelf
> -  ] ++ (if (!nativeOnly) then [
> -    (steamPackages.steam-runtime-wrapped.override {
> -      inherit runtimeOnly;
> -    })
> -  ] else [

you can see how many duplicates we had, more and more launchers were requiring additional dependencies
