From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] motrix: init at 1.6.11
Date: Mon, 28 Nov 2022 13:16:20 +0000
Message-ID: <185804.rc1033529108@nixpkgs.nixlore.dev>
In-Reply-To: <185804.patch.7d7bb6351e7f@nixpkgs.nixlore.dev>
References: <185804@nixpkgs.nixlore.dev> <185804.patch.7d7bb6351e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185804#discussion_r1033529108
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/motrix/default.nix b/pkgs/tools/networking/motrix/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/agalwood/Motrix/releases/download/v${version}/Motrix-${version}.AppImage";
> +    sha256 = "sha256-tE2Q7NM+cQOg+vyqyfRwg05EOMQWhhggTA6S+VT+SkM=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit pname src;

```suggestion
    inherit pname version src;
```
