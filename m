From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/shells: enable strictDeps
Date: Fri, 06 May 2022 14:15:30 +0000
Message-ID: <171823.rc866873063@nixpkgs.nixlore.dev>
In-Reply-To: <171823.patch.ea79263e6082@nixpkgs.nixlore.dev>
References: <171823@nixpkgs.nixlore.dev> <171823.patch.ea79263e6082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171823#discussion_r866873063
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/any-nix-shell/default.nix b/pkgs/shells/any-nix-shell/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "0q27rhjhh7k0qgcdcfm8ly5za6wm4rckh633d0sjz87faffkp90k";
>    };
>  
> +  strictDeps = true;
>    nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ bash];

```suggestion
  buildInputs = [ bash ];
```
