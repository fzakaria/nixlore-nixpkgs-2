From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 19:32:31 +0000
Message-ID: <142371.rc733987923@nixpkgs.nixlore.dev>
In-Reply-To: <142371@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733987923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender-alpha/default.nix b/pkgs/applications/misc/blender-alpha/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +    else [
> +      llvmPackages.openmp SDL Cocoa CoreGraphics ForceFeedback OpenAL OpenGL
> +    ])
> +    ++ optional jackaudioSupport libjack2
> +    ++ optional cudaSupport cudatoolkit
> +    ++ optional colladaSupport opencollada
> +    ++ optional spaceNavSupport libspnav;
> +  pythonPath = with python39Packages; [ numpy requests ];

```suggestion
  pythonPath = with python3Packages; [ numpy requests ];
```
