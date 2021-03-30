From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nullfs: init at 0.3
Date: Tue, 30 Mar 2021 08:37:11 +0000
Message-ID: <117955.rc603895871@nixpkgs.nixlore.dev>
In-Reply-To: <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev> <117955.patch.9c3d134a2919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955#discussion_r603895871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "abbbi";
> +    repo = "nullfsvfs";
> +    rev = "802930fb0e66c3e0ba7c81f2c87caa1dcd874b3f";
> +    sha256 = "13qqc29jaa9s8hb7bvkrv4vfzy9cfmjdpmd4rysppi8x6cdlzhva";
> +  };
> +  hardeningDisable = [ "pic" "format" ];
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +  buildPhase = ''

```suggestion
  };

  hardeningDisable = [ "pic" "format" ];
  nativeBuildInputs = kernel.moduleBuildDependencies;

  buildPhase = ''
```
