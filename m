From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: add withGUI option
Date: Sat, 22 May 2021 13:06:06 +0000
Message-ID: <124017.rc637401948@nixpkgs.nixlore.dev>
In-Reply-To: <124017.patch.576590fbc940@nixpkgs.nixlore.dev>
References: <124017@nixpkgs.nixlore.dev> <124017.patch.576590fbc940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124017#discussion_r637401948
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -18,8 +27,17 @@ in stdenv.mkDerivation rec {
> [...]
> +    libusb1'
> +  ] ++ lib.optionals withGUI [
> +    gtk3
> +  ];
> +  nativeBuildInputs = [
> +    cmake
> +  ] ++ lib.optionals withGUI [
> +    pkgconfig

```suggestion
    pkg-config
```
