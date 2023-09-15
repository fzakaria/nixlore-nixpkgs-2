From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpsolve: init at 3.2.1
Date: Fri, 15 Sep 2023 15:40:53 +0000
Message-ID: <255313.rc1327478375@nixpkgs.nixlore.dev>
In-Reply-To: <255313.patch.d82f297d795f@nixpkgs.nixlore.dev>
References: <255313@nixpkgs.nixlore.dev> <255313.patch.d82f297d795f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255313#discussion_r1327478375
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mpsolve/default.nix b/pkgs/applications/science/math/mpsolve/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    gtk3
> +    qtbase
> +  ];
> +
> +  meta = {
> +    homepage = "https://numpi.dm.unipi.it/scientific-computing-libraries/mpsolve/";
> +    description = "Multiprecision Polynomial Solver";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
