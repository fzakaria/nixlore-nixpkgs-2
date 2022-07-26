From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add option to make a self-contained build
Date: Tue, 26 Jul 2022 08:46:30 +0000
Message-ID: <182273.rc929694438@nixpkgs.nixlore.dev>
In-Reply-To: <182273.patch.19403a85d93d@nixpkgs.nixlore.dev>
References: <182273@nixpkgs.nixlore.dev> <182273.patch.19403a85d93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182273#discussion_r929694438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-build-hook.sh
> @@ -28,6 +34,7 @@ dotnetBuildHook() {
>                  -p:UseAppHost=true \
>                  --configuration "@buildType@" \
>                  --no-restore \
> +                ${selfContainedFlag} \

```suggestion
```
