From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: use resholve.mkDerivation
Date: Tue, 02 Aug 2022 23:23:28 +0000
Message-ID: <157338.rc936110621@nixpkgs.nixlore.dev>
In-Reply-To: <157338.patch.c5181ce2d74a@nixpkgs.nixlore.dev>
References: <157338@nixpkgs.nixlore.dev> <157338.patch.c5181ce2d74a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157338#discussion_r936110621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ftp/default.nix b/pkgs/development/tools/git-ftp/default.nix
> @@ -11,12 +28,67 @@ stdenv.mkDerivation rec {
> [...]
> +    })
> +  ];
> +
>    installPhase = ''
>      make install-all prefix=$out
>    '';
>  
>    buildInputs = [pandoc man];

```suggestion
  nativeBuildInputs = [ pandoc man ];
```
