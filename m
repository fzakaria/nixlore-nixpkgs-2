From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulseaudio: hsphfpd implementation
Date: Wed, 28 Oct 2020 00:15:24 +0000
Message-ID: <101787.rc513105813@nixpkgs.nixlore.dev>
In-Reply-To: <101787.rc512230386@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev> <101787.rc512230386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787#discussion_r513105813
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -26,6 +26,11 @@ in stdenv.mkDerivation rec {
>      sha256 = "1p2ncvjz6alr9n3l5wvq2arqgc7xjs6dqyar1l9jp0z8cfgapkb8";
>    };
>  
> +  patches = [
> +    # ./config-after-first-failure.patch

I will try to work on this, if I find time. One benefit would be having support for absolute volume levels, especially in conjunction with [!239](https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/239#note_479656). Another would be bluetooth battery indicator but that still needs upower support.
