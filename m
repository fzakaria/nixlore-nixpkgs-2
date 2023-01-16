From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Mon, 16 Jan 2023 18:35:10 +0000
Message-ID: <210075.rc1071507185@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1071466004@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1071466004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1071507185
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +      lz4
> +      lzop
> +      squashfsTools
> +      util-linux
> +      xz
> +      zstd
> +    ]}
> +  '';

I can do that actually. It would make it a tad simpler, even if they have distinct requirements (since only the `dracut` command itself runs the framework)
