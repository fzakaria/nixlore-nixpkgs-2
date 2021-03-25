From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] msbuild / omnisharp-roslyn updates
Date: Thu, 25 Mar 2021 18:55:00 +0000
Message-ID: <107977.rc601761285@nixpkgs.nixlore.dev>
In-Reply-To: <107977.patch.0745ed2b73e9@nixpkgs.nixlore.dev>
References: <107977@nixpkgs.nixlore.dev> <107977.patch.0745ed2b73e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107977#discussion_r601761285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/roslyn/default.nix b/pkgs/development/compilers/roslyn/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0yf4f4vpqn9lixr37lkp29m2mk51xcm3ysv2ag332xn6zm5zpm2b";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper dotnet-sdk_5 unzip ];
> +
> +  postPatch = ''
> +  '';

```suggestion
```
