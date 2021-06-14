From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Mon, 14 Jun 2021 12:55:43 +0000
Message-ID: <126785.rc650921494@nixpkgs.nixlore.dev>
In-Reply-To: <126785.patch.f610ecd084ff@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev> <126785.patch.f610ecd084ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#discussion_r650921494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ucarp/default.nix b/pkgs/servers/ucarp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.5.2";
> +
> +  src = fetchurl {
> +    url = "https://download.pureftpd.org/pub/ucarp/ucarp-${version}.tar.bz2";
> +    sha256 = "0qidz5sr55nxlmnl8kcbjsrff2j97b44h9l1dmhvvjl46iji7q7j";
> +  };
> +
> +  nativeBuildInputs = [ libpcap ];

```suggestion
  buildInputs = [ libpcap ];
```
