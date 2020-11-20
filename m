From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-extension-layer: init at 2020-08-25
Date: Fri, 20 Nov 2020 07:20:54 +0000
Message-ID: <104298.rc527485789@nixpkgs.nixlore.dev>
In-Reply-To: <104298.patch.c8d117125473@nixpkgs.nixlore.dev>
References: <104298@nixpkgs.nixlore.dev> <104298.patch.c8d117125473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104298#discussion_r527485789
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-extension-layer/default.nix b/pkgs/tools/graphics/vulkan-extension-layer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "1503z1zj1xvjpry2h7fpg1frx7lcm54zs3azcgiv5i3ar4wqfkz9";
> +  };
> +
> +  nativeBuildInputs = [ cmake jq ];
> +
> +  buildInputs = [ vulkan-headers ];
> +
> +  enableParallelBuilding = true;

You don't need it, cmake enables parallel building by default, see https://github.com/NixOS/nixpkgs/blob/26803925aa41f3ba67d70facc5c020aa20cf70a8/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L127-L130
