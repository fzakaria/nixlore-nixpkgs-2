From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootimages: init at 4.0.3-12704
Date: Mon, 22 May 2023 10:50:28 +0000
Message-ID: <233387.rc1200341746@nixpkgs.nixlore.dev>
In-Reply-To: <233387.patch.98c518221d0a@nixpkgs.nixlore.dev>
References: <233387@nixpkgs.nixlore.dev> <233387.patch.98c518221d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233387#discussion_r1200341746
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/mlxbf-bootimages/default.nix b/pkgs/misc/mlxbf-bootimages/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = with lib; {
> +    description = "BlueField boot images";
> +    homepage = "https://github.com/Mellanox/bootimages";
> +    # It is unclear if the bootimages themselves are Open Source software. They
> +    # never explicitly say they are. They contain Open Source software licensed
> +    # under bsd2, bsd2Patent, bsd3. However, it is probably safer to assume
> +    # they are unfree.
> +    license = licenses.unfree;

link https://github.com/Mellanox/bootimages/issues/3 please in your comment
