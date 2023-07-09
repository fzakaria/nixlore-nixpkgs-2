From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:43:31 +0000
Message-ID: <241537.rc1257391471@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.2132e272405d@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.2132e272405d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257391471
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/serverfiles/default.nix b/pkgs/development/python-modules/serverfiles/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "serverfiles" ];
> +
> +  meta = {
> +    description = "An utility that accesses files on a HTTP server and stores them locally for reuse";
> +    homepage = "https://github.com/biolab/serverfiles";
> +    license = [ lib.licenses.gpl3 ];

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/biolab/serverfiles/blob/00f60a9f4a841b5aae54f678d8bebfb0161dbb7b/LICENSE.txt#L9C40-L9C40
