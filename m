From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gibo: 1.0.6 -> 2.2.4
Date: Mon, 12 Apr 2021 15:25:30 +0000
Message-ID: <118380.rc611729400@nixpkgs.nixlore.dev>
In-Reply-To: <118380.patch.10d036c9362c@nixpkgs.nixlore.dev>
References: <118380@nixpkgs.nixlore.dev> <118380.patch.10d036c9362c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118380#discussion_r611729400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gibo/default.nix b/pkgs/tools/misc/gibo/default.nix
> @@ -2,21 +2,21 @@
> [...]
> -    sha256 = "07j3sv9ar9l074krajw8nfmsfmdp836irsbd053dbqk2v880gfm6";
> +    sha256 = "0d3596yfyic6sarny23aw4yrb6gr7adpiw5cxx20fqj7xpw72m7a";
>    };
>  
>    phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/bash-completion/completions

```suggestion
    mkdir -p $out/bin
```
