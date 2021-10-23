From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Sat, 23 Oct 2021 00:05:41 +0000
Message-ID: <142371.rc734896185@nixpkgs.nixlore.dev>
In-Reply-To: <142371.rc733243561@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.rc733243561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r734896185
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -162,7 +162,9 @@ with pkgs;
>        }
>      '');
>  
> -  addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };
> +    addOpenGLRunpath = callPackage ../build-support/add-opengl-runpath { };

This isn't fixed yet.
