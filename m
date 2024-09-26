From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Thu, 26 Sep 2024 17:55:00 +0000
Message-ID: <219169.rc1777524878@nixpkgs.nixlore.dev>
In-Reply-To: <219169.patch.289411e92bbc@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev> <219169.patch.289411e92bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#discussion_r1777524878
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sasquatch/package.nix b/pkgs/by-name/sa/sasquatch/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      homepage = "https://github.com/onekey-sec/sasquatch";
> +      description = "Set of patches to the standard unsquashfs utility (part of squashfs-tools) that attempts to add support for as many hacked-up vendor-specific SquashFS implementations as possible";
> +      license = licenses.gpl2Plus;
> +      maintainers = with maintainers; [ vlaci ];
> +      platforms = platforms.unix;
> +      mainProgram = if bigEndian then "sasquatch-v4be" else "sasquatch";
> +    };
> +  };

```suggestion
  });
```
