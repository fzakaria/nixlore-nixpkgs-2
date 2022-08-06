From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Sat, 06 Aug 2022 21:30:51 +0000
Message-ID: <181512.rc939577346@nixpkgs.nixlore.dev>
In-Reply-To: <181512.patch.886280e8a9b8@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev> <181512.patch.886280e8a9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#discussion_r939577346
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/versions/5.0.nix b/pkgs/development/compilers/dotnet/versions/5.0.nix
> @@ -0,0 +1,64 @@
> +{ buildAspNetCore, buildNetRuntime, buildNetSdk, icu }:
> +
> +# v5.0 (current)

I know this was an issue prior to this PR as well, but it'd be nice if this comment were to be updated to communicate this version is EOL.
