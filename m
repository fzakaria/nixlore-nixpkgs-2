From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootctl: init at 1.1-6
Date: Mon, 15 May 2023 14:45:03 +0000
Message-ID: <232051.rc1193949602@nixpkgs.nixlore.dev>
In-Reply-To: <232051.rc1193934293@nixpkgs.nixlore.dev>
References: <232051@nixpkgs.nixlore.dev> <232051.rc1193934293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232051#discussion_r1193949602
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mlxbf-bootctl/default.nix b/pkgs/tools/misc/mlxbf-bootctl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out"/bin
> +    cp -a mlxbf-bootctl "$out"/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Control BlueField boot partitions";
> +    homepage = "https://github.com/Mellanox/mlxbf-bootctl";

`https://github.com/Mellanox/mlxbf-bootctl/tags` might be enough
