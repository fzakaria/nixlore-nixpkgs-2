From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add option to make a self-contained build
Date: Tue, 26 Jul 2022 08:48:29 +0000
Message-ID: <182273.rc929696453@nixpkgs.nixlore.dev>
In-Reply-To: <182273.patch.19403a85d93d@nixpkgs.nixlore.dev>
References: <182273@nixpkgs.nixlore.dev> <182273.patch.19403a85d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182273#discussion_r929696453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -15,7 +21,7 @@ dotnetInstallHook() {
>                  --output "$out/lib/${pname}" \
>                  --configuration "@buildType@" \
>                  --no-build \
> -                --no-self-contained \

We had this flag here before but not in pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh . Is it optional and defaults to no being self-contained or do we need to add it to the other file, too. I am confused.
