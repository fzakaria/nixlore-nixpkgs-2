From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deepin/dde}-kwin: init
Date: Mon, 10 Apr 2023 16:56:10 +0000
Message-ID: <215075.rc1161894900@nixpkgs.nixlore.dev>
In-Reply-To: <215075.patch.a89f0a0e0734@nixpkgs.nixlore.dev>
References: <215075@nixpkgs.nixlore.dev> <215075.patch.a89f0a0e0734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215075#discussion_r1161894900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/deepin-kwin/default.nix b/pkgs/desktops/deepin/core/deepin-kwin/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deepin-kwin";
> +  version = "5.24.3-deepin.1.9";
> +
> +  /*
> +    Here are no buildable tag in github:

```suggestion
    There are no buildable tag in github:
```
