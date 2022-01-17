From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ripe-atlas-sagan: init at 1.3.1
Date: Mon, 17 Jan 2022 08:38:41 +0000
Message-ID: <155267.rc785737983@nixpkgs.nixlore.dev>
In-Reply-To: <155267.patch.19c8149641c9@nixpkgs.nixlore.dev>
References: <155267@nixpkgs.nixlore.dev> <155267.patch.19c8149641c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155267#discussion_r785737983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "A parsing library for RIPE Atlas measurements results";
> +    homepage = "https://github.com/RIPE-NCC/ripe-atlas-sagan";
> +    license = licenses.gpl3;

There is no mentioning about "+/Plus".

```suggestion
    license = licenses.gpl3Only;
```
