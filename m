From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Flutter fixup
Date: Sun, 20 Feb 2022 16:49:28 +0000
Message-ID: <160942.rc810653849@nixpkgs.nixlore.dev>
In-Reply-To: <160942.patch.0bd82b7767fc@nixpkgs.nixlore.dev>
References: <160942@nixpkgs.nixlore.dev> <160942.patch.0bd82b7767fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160942#discussion_r810653849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -63,6 +63,9 @@ let
>        nukeReferences
>      ];
>  
> +    # avoid pub phase
> +    buildPhase = "true";

```suggestion
    dontBuild = true;
```
