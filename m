From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramboxpro: Migrate to using an AppImage
Date: Fri, 08 Jan 2021 17:56:55 +0000
Message-ID: <108787.rc554102207@nixpkgs.nixlore.dev>
In-Reply-To: <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
References: <108787@nixpkgs.nixlore.dev> <108787.patch.0bbfc96e61a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108787#discussion_r554102207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -46,6 +13,27 @@ stdenv.mkDerivation rec {
> [...]
> +    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.AppImage";
> +    name = "${name}.AppImage";
> +    sha256 = "18383v3g26hd1czvw06gmjn8bdw2w9c7zb04zkfl6szgakrv26x4";
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit name src; };
> +in
> +{

Please fix the eval error.

```suggestion
```
