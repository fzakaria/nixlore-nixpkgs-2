From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 15 Sep 2023 00:06:57 +0000
Message-ID: <252047.rc1326636399@nixpkgs.nixlore.dev>
In-Reply-To: <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.patch.217d974d847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1326636399
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -113,13 +128,17 @@ in
>        qtwebchannel
>      ]);
>  
> +    propagatedBuildInputs = [
> +      quarto
> +    ];
> +

```suggestion
```
This shouldn't be necessary as quarto path is hardcoded.
