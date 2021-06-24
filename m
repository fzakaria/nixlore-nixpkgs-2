From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gcc for emacs wrapper so native-comp works
Date: Thu, 24 Jun 2021 10:59:20 +0000
Message-ID: <127980.rc657844573@nixpkgs.nixlore.dev>
In-Reply-To: <127980.patch.82003f428c6c@nixpkgs.nixlore.dev>
References: <127980@nixpkgs.nixlore.dev> <127980.patch.82003f428c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127980#discussion_r657844573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -34,6 +34,7 @@ self: let
>    elpaBuild = import ../../../../build-support/emacs/elpa.nix {
>      inherit lib stdenv texinfo writeText;
>      inherit (self) emacs;
> +    inherit gcc;

```suggestion
    inherit lib stdenv texinfo writeText gcc;
    inherit (self) emacs;
```
