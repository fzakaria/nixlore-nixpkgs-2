From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: include desktop, icon and mime files
Date: Sat, 10 Apr 2021 16:39:24 +0000
Message-ID: <119055.rc611066008@nixpkgs.nixlore.dev>
In-Reply-To: <119055.patch.b5c90bb4da05@nixpkgs.nixlore.dev>
References: <119055@nixpkgs.nixlore.dev> <119055.patch.b5c90bb4da05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119055#discussion_r611066008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -227,10 +229,19 @@ stdenv.mkDerivation rec {
> [...]
> +
> +        "runHook postInstall"
>        ])
>      )
>    ;
>  
> +  postInstall = ''
> +    install -d $out/share

```suggestion
    mkdir -p $out/share
```
