From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esbuild: init at 0.11.12
Date: Wed, 21 Apr 2021 20:50:23 +0000
Message-ID: <120089.rc617867382@nixpkgs.nixlore.dev>
In-Reply-To: <120089.patch.2e5817e0a293@nixpkgs.nixlore.dev>
References: <120089@nixpkgs.nixlore.dev> <120089.patch.2e5817e0a293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120089#discussion_r617867382
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/esbuild/default.nix b/pkgs/development/tools/esbuild/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "1n5538yik72x94vzfq31qaqrkpxds5xys1wlibw2gn2am0z5c06q";
> +
> +  meta = with lib; {
> +    description = "An extremely fast JavaScript bundler";
> +    homepage = "https://esbuild.github.io";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lucus16 ];
> +    platforms = platforms.all;

Can be removed, as it's the default as far as I remember.
