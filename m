From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snagboot: init at 1.0
Date: Mon, 29 May 2023 21:11:55 +0000
Message-ID: <234535.rc1209558818@nixpkgs.nixlore.dev>
In-Reply-To: <234535.patch.cf377038df02@nixpkgs.nixlore.dev>
References: <234535@nixpkgs.nixlore.dev> <234535.patch.cf377038df02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234535#discussion_r1209558818
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snagboot/default.nix b/pkgs/applications/misc/snagboot/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  # There are no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/bootlin/snagboot";
> +    license = licenses.gpl2;
> +    description = "Generic recovery and reflashing tool for embedded platforms";
> +    maintainers = with maintainers; [ otavio ];

```suggestion
    homepage = "https://github.com/bootlin/snagboot";
    description = "Generic recovery and reflashing tool for embedded platforms";
    license = lib.licenses.gpl2;
    maintainers = with lib.maintainers; [ otavio ];
```
