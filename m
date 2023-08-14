From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biber{,-ms}: misc biber fixes
Date: Mon, 14 Aug 2023 12:17:22 +0000
Message-ID: <249108.rc1293385339@nixpkgs.nixlore.dev>
In-Reply-To: <249108.patch.1729f37d2b44@nixpkgs.nixlore.dev>
References: <249108@nixpkgs.nixlore.dev> <249108.patch.1729f37d2b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249108#discussion_r1293385339
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/biber-ms/default.nix b/pkgs/tools/typesetting/biber-ms/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    shortenPerlShebang "$out"/bin/biber-ms
> +  '';
> +
> +  meta = with lib; {
> +    description = "Backend for BibLaTeX (multiscript version)";
> +    license = biberSource.meta.license;
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.xworld21 ];

@ttuegel do you want to be maintainer for biber-ms?
