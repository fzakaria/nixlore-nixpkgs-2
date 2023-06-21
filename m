From: "eddsteel" <eddsteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wavebox: 4.11.3->10.114.26-2
Date: Wed, 21 Jun 2023 17:10:39 +0000
Message-ID: <200938.rc1237330731@nixpkgs.nixlore.dev>
In-Reply-To: <200938.rc1237069319@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev> <200938.rc1237069319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938#discussion_r1237330731
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,67 +1,89 @@
> [...]
> +stdenv.mkDerivation {
>    pname = "wavebox";
>    inherit version;
>    src = fetchurl {
> -    url = "https://github.com/wavebox/waveboxapp/releases/download/v${version}/${tarball}";
> -    sha256 = "0z04071lq9bfyrlg034fmvd4346swgfhxbmsnl12m7c2m2b9z784";
> +    url = "https://download.wavebox.app/stable/linux/tar/${tarball}";
> +    sha256 = "084z1fgvsb797abxh94d442q5n3xrmwmfxf9sk7lm6scda43nl9a";

Thanks, I'll update to the latest version.
