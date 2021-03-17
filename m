From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Wed, 17 Mar 2021 21:00:43 +0000
Message-ID: <116646.rc596379017@nixpkgs.nixlore.dev>
In-Reply-To: <116646.r614779117@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev> <116646.r614779117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#discussion_r596379017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/lldb.nix b/pkgs/development/compilers/llvm/12/lldb.nix
> @@ -0,0 +1,99 @@
> [...]
> +  buildPhase = ''
> +    make docs-lldb-man
> +  '';
> +
> +  propagatedBuildInputs = [];
> +
> +  installPhase = ''
> +    # manually install lldb man page

```suggestion
  # manually install lldb man page
  installPhase = ''
```
