From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added Kodi elementum plugin(binary)
Date: Mon, 11 Oct 2021 12:52:02 +0000
Message-ID: <140386.rc726089791@nixpkgs.nixlore.dev>
In-Reply-To: <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev> <140386.patch.1b3f31f56ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386#discussion_r726089791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/elementum/default.nix b/pkgs/applications/video/kodi-packages/elementum/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out${addonDir}/${namespace}/
> +    cp -r ./ $out${addonDir}/${namespace}/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://elementumorg.github.io/";
> +    description = "Elementum addon is an addon for Kodi, that manages your virtual library, syncs with your Trakt account .";
> +    license = lib.licenses.unfree;

```suggestion
    license = licenses.unfree;
```
