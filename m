From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dina-font: use fonttosfnt instead of fontforge to generate OTB files
Date: Wed, 16 Jun 2021 16:47:14 +0000
Message-ID: <126955.c862542300@nixpkgs.nixlore.dev>
In-Reply-To: <126955@nixpkgs.nixlore.dev>
References: <126955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126955#issuecomment-862542300
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 suggestion:
> 
>     * warning: [patch-phase](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md)
>       `patchPhase` should not be overridden, use `postPatch` instead.
>       Near pkgs/data/fonts/dina/default.nix:19:3:
>       ```
>          |
>       19 |   patchPhase = "sed -i 's/microsoft-cp1252/ISO8859-1/' *.bdf";
>          |   ^
>       ```

Done
