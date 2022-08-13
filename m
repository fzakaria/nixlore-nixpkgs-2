From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Sat, 13 Aug 2022 12:07:59 +0000
Message-ID: <182981.rc945132284@nixpkgs.nixlore.dev>
In-Reply-To: <182981.patch.355a150e8aa3@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.patch.355a150e8aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r945132284
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pytestCheckHook
> +    requests-wsgi-adapter
> +    trustme
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/frostming/unearth";
> +    description = "A utility to fetch and download python packages ";

```suggestion
    description = "A utility to fetch and download python packages";
```
