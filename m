From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkd3d and vkd3d-proton: init
Date: Sat, 29 Apr 2023 16:21:10 +0000
Message-ID: <227546.rc1181098670@nixpkgs.nixlore.dev>
In-Reply-To: <227546.rc1181091666@nixpkgs.nixlore.dev>
References: <227546@nixpkgs.nixlore.dev> <227546.rc1181091666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227546#discussion_r1181098670
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vkd3d-proton/default.nix b/pkgs/development/libraries/vkd3d-proton/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +                "vkd3d_version = vcs_tag( fallback : '${realVersion}'",
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.winehq.org/wine/vkd3d";
> +    description =
> +      "A fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
> +    license = lib.licenses.lgpl21;

I think that using these "native" builds is still quite niche, most usage is through proton/wine I guess.
