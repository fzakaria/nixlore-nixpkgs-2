From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.4
Date: Wed, 27 Jan 2021 15:53:09 +0000
Message-ID: <110904.rc565422829@nixpkgs.nixlore.dev>
In-Reply-To: <110904.patch.df3a19b9d7f4@nixpkgs.nixlore.dev>
References: <110904@nixpkgs.nixlore.dev> <110904.patch.df3a19b9d7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110904#discussion_r565422829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkBasalt/default.nix b/pkgs/tools/graphics/vkBasalt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, glslang
> +, meson
> +, ninja
> +, pkg-config
> +, libX11
> +, spirv-headers
> +, vulkan-headers
> +, vkBasalt32 ? null

```suggestion
, vkBasalt32
```

That check is not required I think.
