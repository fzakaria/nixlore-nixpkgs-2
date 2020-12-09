From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soco: fixup and adopt
Date: Wed, 09 Dec 2020 03:38:39 +0000
Message-ID: <106405.rc538981394@nixpkgs.nixlore.dev>
In-Reply-To: <106405.patch.13b73ddeb0e9@nixpkgs.nixlore.dev>
References: <106405@nixpkgs.nixlore.dev> <106405.patch.13b73ddeb0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106405#discussion_r538981394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
> @@ -1,29 +1,54 @@
> [...]
>      sphinx_rtd_theme
>    ];
>  
> -  meta = {
> +  meta = with lib; {
>      homepage = "http://python-soco.com/";
>      description = "A CLI and library to control Sonos speakers";
>      license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
