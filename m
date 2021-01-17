From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapixel: init at 1.0.2
Date: Sun, 17 Jan 2021 08:31:46 +0000
Message-ID: <109567.rc559097219@nixpkgs.nixlore.dev>
In-Reply-To: <109567.patch.a67d49dfefc9@nixpkgs.nixlore.dev>
References: <109567@nixpkgs.nixlore.dev> <109567.patch.a67d49dfefc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109567#discussion_r559097219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/metapixel/default.nix b/pkgs/tools/graphics/metapixel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    cp metapixel-prepare $out/bin/metapixel-prepare
> +    cp metapixel-sizesort $out/bin/metapixel-sizesort
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/schani/metapixel";
> +    description = "Tool for generating photomosaics";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
