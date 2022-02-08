From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 14:55:35 +0000
Message-ID: <158626.rc801721908@nixpkgs.nixlore.dev>
In-Reply-To: <158626.patch.2798d25038ce@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev> <158626.patch.2798d25038ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#discussion_r801721908
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
> @@ -49,15 +52,18 @@ stdenv.mkDerivation rec {
> [...]
>  
>    buildInputs = [
>      fftwFloat
> +    fmt
>      glib
>      glibmm
>      gtk4
>      gtkmm4

From [changelog](https://github.com/wwmm/easyeffects/blob/v6.2.3/CHANGELOG.md):

> GTKMM and GLIBMM are not a dependency anymore. We now use gtk4 directly.
