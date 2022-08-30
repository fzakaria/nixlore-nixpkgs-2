From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Tue, 30 Aug 2022 15:16:36 +0000
Message-ID: <187987.rc958617664@nixpkgs.nixlore.dev>
In-Reply-To: <187987@nixpkgs.nixlore.dev>
References: <187987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187987#discussion_r958617664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      makeWrapper "$file" "$out/bin/$(basename "$file")" \
> +        --set-default XRAY_LOCATION_ASSET ${assetsDrv}/share/xray
> +    done
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/XTLS/Xray-core";
> +    description = "Xray, Penetrates Everything. Also the best v2ray-core, with XTLS support and fully compatible configuration";

```suggestion
    description = "Xray, Penetrates Everything. Also the best v2ray-core, with XTLS support and fully compatible configuration";
    homepage = "https://github.com/XTLS/Xray-core";
```
