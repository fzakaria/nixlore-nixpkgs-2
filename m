From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 15 Oct 2021 03:28:26 +0000
Message-ID: <139354.rc729498911@nixpkgs.nixlore.dev>
In-Reply-To: <139354.patch.216dd5b740f9@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev> <139354.patch.216dd5b740f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#discussion_r729498911
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -284,6 +284,10 @@ in
>        source = "${nvidia_x11.bin}/share/nvidia/nvidia-application-profiles-rc";
>      };
>  
> +    # 'nvidia_x11' installs it's files to /run/opengl-driver/...

```suggestion
    # 'nvidia_x11' installs its files to /run/opengl-driver/...
```
