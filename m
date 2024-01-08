From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:01:53 +0000
Message-ID: <190129.rc1445452985@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445452985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  prepFlags = [];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    # The build process tries to overwrite some things in the sdk (e.g.
> +    # SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.

```suggestion
    # The build process tries to overwrite some things in the sdk
    # (e.g. SourceBuild.MSBuildSdkResolver.dll), so it needs to be mutable.
```
