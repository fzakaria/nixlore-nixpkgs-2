From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-extension-layer: init at 2020-08-25
Date: Thu, 19 Nov 2020 17:50:31 +0000
Message-ID: <104298.rc527082843@nixpkgs.nixlore.dev>
In-Reply-To: <104298.patch.c8d117125473@nixpkgs.nixlore.dev>
References: <104298@nixpkgs.nixlore.dev> <104298.patch.c8d117125473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104298#discussion_r527082843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-extension-layer/default.nix b/pkgs/tools/graphics/vulkan-extension-layer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "Layers providing Vulkan features when native support is unavailable";
> +    homepage = "https://github.com/KhronosGroup/Vulkan-ExtensionLayer/";
> +    platforms = platforms.linux;
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.expipiplus1 ];

```suggestion
    maintainers = with maintainers; [ expipiplus1 ];
```
