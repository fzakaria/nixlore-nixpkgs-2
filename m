From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulseaudio: hsphfpd implementation
Date: Mon, 26 Oct 2020 19:59:01 +0000
Message-ID: <101787.rc512231641@nixpkgs.nixlore.dev>
In-Reply-To: <101787.rc512230386@nixpkgs.nixlore.dev>
References: <101787@nixpkgs.nixlore.dev> <101787.rc512230386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101787#discussion_r512231641
X-GitHub-Login: eadwu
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

Read the description, it's a reference implementation, as well as the root MR request, https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/merge_requests/288

I'm not planning on ever getting this into shape, I can't tell any functionality difference between this over the normal pulseaudio, actually causes more instability for me.

But some people showed interest in it, thus why I created the draft.
