From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texmacs: 1.99.15 -> 1.99.18
Date: Wed, 27 Jan 2021 13:59:49 +0000
Message-ID: <110928.rc565329170@nixpkgs.nixlore.dev>
In-Reply-To: <110928.patch.7b1244864e22@nixpkgs.nixlore.dev>
References: <110928@nixpkgs.nixlore.dev> <110928.patch.7b1244864e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110928#discussion_r565329170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
> @@ -16,19 +16,17 @@
> [...]
> -  version = "1.99.15";
> +  version = "1.99.18";
>    common = callPackage ./common.nix {
>      inherit tex extraFonts chineseFonts japaneseFonts koreanFonts;
>    };
>  in
>  mkDerivation {
>    name = "${pname}-${version}";

```suggestion
  inherit pname version;
```
