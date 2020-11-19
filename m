From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-extension-layer: init at 2020-08-25
Date: Thu, 19 Nov 2020 17:50:18 +0000
Message-ID: <104298.rc527082677@nixpkgs.nixlore.dev>
In-Reply-To: <104298.patch.c8d117125473@nixpkgs.nixlore.dev>
References: <104298@nixpkgs.nixlore.dev> <104298.patch.c8d117125473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104298#discussion_r527082677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-extension-layer/default.nix b/pkgs/tools/graphics/vulkan-extension-layer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      jq <"$f" >tmp.json ".layer.library_path = \"$out/lib/\" + .layer.library_path"
> +      mv tmp.json "$f"
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      "Layers providing Vulkan features when native support is unavailable";

```suggestion
    description = "Layers providing Vulkan features when native support is unavailable";
```
