From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Thu, 24 Dec 2020 15:07:03 +0000
Message-ID: <104658.rc548554165@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.3dbd3d11e33e@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.3dbd3d11e33e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r548554165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
> @@ -0,0 +1,74 @@
> [...]
> +  pyStrokeVer = "20121124";
> +  pyStroke = fetchurl {
> +    url = "http://download.fcitx-im.org/data/py_stroke-20121124.tar.gz";
> +    sha256 = "0j72ckmza5d671n2zg0psg7z9iils4gyxz7jgkk54fd4pyljiccf";
> +  };
> +  pyTableVer = "20121124";
> +  pyTable = fetchurl {
> +    url = "http://download.fcitx-im.org/data/py_table-20121124.tar.gz";

```suggestion
    url = "http://download.fcitx-im.org/data/py_table-${pyTableVer}.tar.gz";
```
