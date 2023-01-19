From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: init at 059
Date: Thu, 19 Jan 2023 15:53:19 +0000
Message-ID: <210075.rc1081472676@nixpkgs.nixlore.dev>
In-Reply-To: <210075.rc1071466004@nixpkgs.nixlore.dev>
References: <210075@nixpkgs.nixlore.dev> <210075.rc1071466004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210075#discussion_r1081472676
X-GitHub-Login: SuperSandro2000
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

Yeah, that would be a tradeoff to make things a bit less complex. You're choice.
