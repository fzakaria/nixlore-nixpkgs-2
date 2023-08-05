From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Sat, 05 Aug 2023 22:11:55 +0000
Message-ID: <245789.rc1285128605@nixpkgs.nixlore.dev>
In-Reply-To: <245789.rc1285029556@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.rc1285029556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1285128605
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh b/pkgs/development/compilers/cudatoolkit/auto-add-opengl-runpath-hook.sh
> @@ -1,14 +1,22 @@
> [...]
> +    fi
> +  done
> +)
>  
>  if [ -z "${dontUseAutoAddOpenGLRunpath-}" ]; then
> -    echo "Using autoAddOpenGLRunpathPhase"
> -    postFixupHooks+=(autoAddOpenGLRunpathPhase)
> +  echo "Using autoAddOpenGLRunpathPhase"

My rewrite uses 2-space tabs so this is to make it consistent.
