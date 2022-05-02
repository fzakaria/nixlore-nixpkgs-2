From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Mon, 02 May 2022 02:22:41 +0000
Message-ID: <169966.rc862561083@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862377974@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862377974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862561083
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  enableParallelBuilding = true;
> +
> +  prePatch = ''
> +
> +    substituteInPlace "./Makefile" \

quotes and relative path removed
