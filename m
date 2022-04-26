From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vulkan: 1.2.198.0 -> 1.3.211.0
Date: Tue, 26 Apr 2022 05:48:56 +0000
Message-ID: <170366.rc858298590@nixpkgs.nixlore.dev>
In-Reply-To: <170366.rc858256558@nixpkgs.nixlore.dev>
References: <170366@nixpkgs.nixlore.dev> <170366.rc858256558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170366#discussion_r858298590
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-extension-layer/default.nix b/pkgs/tools/graphics/vulkan-extension-layer/default.nix
> @@ -2,14 +2,14 @@
> [...]
>  
>    src = (assert version == vulkan-headers.version;
>      fetchFromGitHub {
>        owner = "KhronosGroup";
>        repo = "Vulkan-ExtensionLayer";
>        rev = "sdk-${version}";
> -      sha256 = "sha256-g674rw8lXyP1WUoJmbRRL7s+1Yxs00sR04+hTQ3l3dE=";
> +      sha256 = "sha256-g674ra8lXyP1WUoJmbRRL7s+1Yxs00sR04+hTQ3l3dE=";

@sgillespie Could you squash the commits and update this hash please?
