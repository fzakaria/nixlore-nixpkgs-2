From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ton: init at 2023.01
Date: Thu, 19 Jan 2023 09:32:24 +0000
Message-ID: <211294.rc1081008402@nixpkgs.nixlore.dev>
In-Reply-To: <211294.patch.56ef7f8e5f88@nixpkgs.nixlore.dev>
References: <211294@nixpkgs.nixlore.dev> <211294.patch.56ef7f8e5f88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211294#discussion_r1081008402
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ton/default.nix b/pkgs/applications/blockchains/ton/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    readline
> +    zlib
> +  ];
> +
> +  meta = with lib; {
> +    description = "The next gen network to unite all blockchains and the existing Internet";
> +    homepage = "https://ton.org/";
> +    license = licenses.gpl2Only;

License is LGPLv2 not GPLv2

```suggestion
    license = licenses.lgpl2Only;
```
