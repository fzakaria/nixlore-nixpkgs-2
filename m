From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:03:03 +0000
Message-ID: <190129.rc1445453910@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445453910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/vmr.nix b/pkgs/development/compilers/dotnet/sdk/vmr.nix
> @@ -0,0 +1,189 @@
> [...]
> +      --arg url "file://$(echo "${dotnetSdk.artifacts}"/*.tar.gz)" \
> +      > eng/Versions.props~
> +    mv eng/Versions.props{~,}
> +
> +    patchShebangs $(find -name \*.sh -type f -executable)
> +
> +    # I'm not sure why this is required, but these files seem to use the wrong
> +    # property name.

```suggestion
    # I'm not sure why this is required, but these files seem to use the wrong property name.
```
