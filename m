From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Tue, 04 Oct 2022 10:14:04 +0000
Message-ID: <187987.rc986687138@nixpkgs.nixlore.dev>
In-Reply-To: <187987@nixpkgs.nixlore.dev>
References: <187987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187987#discussion_r986687138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    for file in $out/bin/*; do
> +      makeWrapper "$file" "$out/bin/$(basename "$file")" \
> +        --set-default XRAY_LOCATION_ASSET ${assetsDrv}/share/xray
> +    done
> +  '';
> +
> +  meta = {
> +    description = "Xray, Penetrates Everything. Also the best v2ray-core, with XTLS support and fully compatible configuration";

Could we provide a more useful description of what this software *does*?  I still don't know after reading this.  The current text sounds like some kind of tagline I'd find on an unhelpful blingy corporate website.
