From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-extension-layer: init at 2020-08-25
Date: Fri, 20 Nov 2020 07:25:36 +0000
Message-ID: <104298.rc527487569@nixpkgs.nixlore.dev>
In-Reply-To: <104298.rc527485789@nixpkgs.nixlore.dev>
References: <104298@nixpkgs.nixlore.dev> <104298.rc527485789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104298#discussion_r527487569
X-GitHub-Login: expipiplus1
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

Fixed, thanks!
