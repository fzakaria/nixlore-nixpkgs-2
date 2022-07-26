From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add option to make a self-contained build
Date: Tue, 26 Jul 2022 13:35:31 +0000
Message-ID: <182273.rc929973625@nixpkgs.nixlore.dev>
In-Reply-To: <182273.rc929696453@nixpkgs.nixlore.dev>
References: <182273@nixpkgs.nixlore.dev> <182273.rc929696453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182273#discussion_r929973625
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -15,7 +21,7 @@ dotnetInstallHook() {
>                  --output "$out/lib/${pname}" \
>                  --configuration "@buildType@" \
>                  --no-build \
> -                --no-self-contained \

Not super familiar with the process and what's required, but I will add that I was unable to build #182972 without first ensuring this line was changed to `--self-contained`, or using this PR and enabling the `selfContainedBuild` flag
