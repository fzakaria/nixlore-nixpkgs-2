From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dafny: 2.3.0 -> 3.7.3
Date: Sun, 07 Aug 2022 20:20:22 +0000
Message-ID: <185327.rc939717786@nixpkgs.nixlore.dev>
In-Reply-To: <185327.patch.a51403e1f583@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev> <185327.patch.a51403e1f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327#discussion_r939717786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
> @@ -169,107 +172,23 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
> [...]
> -        -e 's/ Visible="False"//' \
> -        -e "s/Exists(\$(CodeContractsInstallDir))/Exists('\$(CodeContractsInstallDir)')/" \
> -        Source/*/*.csproj
> -    '';
> -
>      preBuild = ''
> -      ln -s ${z3} Binaries/z3
> +      ln -s ${pkgs.z3} Binaries/z3

```suggestion
      ln -s ${z3} Binaries/z3
```
