From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openboard: init at 1.6.1
Date: Mon, 26 Apr 2021 08:33:33 +0000
Message-ID: <120701.rc620083811@nixpkgs.nixlore.dev>
In-Reply-To: <120701.patch.8a41a6077344@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev> <120701.patch.8a41a6077344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701#discussion_r620083811
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      mimeType = "application/ubz";
> +      categories = "Education;";
> +      startupNotify = true;
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preBuild

```suggestion
    runHook preInstall
```
