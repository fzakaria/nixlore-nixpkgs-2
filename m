From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vk-bootstrap: init at 0.5
Date: Wed, 12 Oct 2022 11:01:31 +0000
Message-ID: <184600.rc993311589@nixpkgs.nixlore.dev>
In-Reply-To: <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
References: <184600@nixpkgs.nixlore.dev> <184600.patch.14a7e7154b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184600#discussion_r993311589
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vk-bootstrap/default.nix b/pkgs/development/libraries/vk-bootstrap/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ vulkan-headers glfw catch2 ];
> +
> +  cmakeFlags = [
> +    "-DVK_BOOTSTRAP_VULKAN_HEADER_DIR=${vulkan-headers}/include"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Vulkan Bootstrapping Iibrary";

```suggestion
    description = "Vulkan Bootstrapping Library";
```
