From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.8.1 -> 0.9.0
Date: Sat, 25 Dec 2021 20:34:15 +0000
Message-ID: <151518.rc775168294@nixpkgs.nixlore.dev>
In-Reply-To: <151518.patch.d9c13cf44ec1@nixpkgs.nixlore.dev>
References: <151518@nixpkgs.nixlore.dev> <151518.patch.d9c13cf44ec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151518#discussion_r775168294
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3596,7 +3596,9 @@ with pkgs;
>  
>    reg = callPackage ../tools/virtualization/reg { };
>  
> -  river = callPackage ../applications/window-managers/river { };
> +  river = callPackage ../applications/window-managers/river {
> +    zig = zig_0_8_1;
> +  };

```suggestion
  river = callPackage ../applications/window-managers/river { };
```

river 0.1.2 calls for zig 0.9.0 now, otherwise LGTM
