From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Fri, 04 Mar 2022 22:33:04 +0000
Message-ID: <161522.rc819961264@nixpkgs.nixlore.dev>
In-Reply-To: <161522.patch.5fb9ee7f05e4@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.patch.5fb9ee7f05e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r819961264
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/dxvk.nix b/pkgs/misc/dxvk/dxvk.nix
> @@ -0,0 +1,50 @@
> [...]
> +      "--prefix" "${placeholder "out"}"
> +    ];
> +
> +  meta = {
> +    description = "A Vulkan-based translation layer for Direct3D 9/10/11";
> +    homepage = "https://github.com/doitsujin/dxvk";
> +    changelog = "https://github.com/doitsujin/dxvk/releases";
> +    maintainer = [ lib.maintainers.reckenrode ];

```suggestion
    maintainers = [ lib.maintainers.reckenrode ];
```
