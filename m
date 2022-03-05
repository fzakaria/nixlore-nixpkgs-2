From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Sat, 05 Mar 2022 00:20:05 +0000
Message-ID: <161522.rc819995547@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc819961264@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc819961264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r819995547
X-GitHub-Login: reckenrode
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

Thanks. I fixed these in the refactor I did based on the other feedback.
