From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 22:26:39 +0000
Message-ID: <168380.rc848919863@nixpkgs.nixlore.dev>
In-Reply-To: <168380.patch.83b4eec3622f@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.patch.83b4eec3622f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848919863
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    inherit cudaSupport cudaPackages;
> +  };
> +
> +  meta = with lib; {
> +    description = ''
> +      A high-level C++ parallel algorithms library
> +      that builds on top of CUDA, TBB, OpenMP, etc.
> +    '';

```suggestion
    description = "A high-level C++ parallel algorithms library that builds on top of CUDA, TBB, OpenMP, etc";
```
