From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootctl: init at 1.1-6
Date: Mon, 15 May 2023 14:40:07 +0000
Message-ID: <232051.rc1193942849@nixpkgs.nixlore.dev>
In-Reply-To: <232051.rc1193934293@nixpkgs.nixlore.dev>
References: <232051@nixpkgs.nixlore.dev> <232051.rc1193934293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232051#discussion_r1193942849
X-GitHub-Login: nikstur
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

You're expecting too much from Nvidia, they don't have a changelog lol. I could compare this tag with the one before it: https://github.com/Mellanox/mlxbf-bootctl/compare/mlxbf-bootctl-1.1-5...mlxbf-bootctl-1.1-6
Would that be appropriate?
