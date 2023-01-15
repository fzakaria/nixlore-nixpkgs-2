From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Sun, 15 Jan 2023 15:08:19 +0000
Message-ID: <210477.rc1070619471@nixpkgs.nixlore.dev>
In-Reply-To: <210477.patch.70fc129915e1@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.patch.70fc129915e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1070619471
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/image-editor/default.nix b/pkgs/desktops/deepin/library/image-editor/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DVERSION=${version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "image editor lib for dtk";

```suggestion
    description = "Image editor lib for dtk";
```
