From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 11:21:55 +0000
Message-ID: <88767.rc429625978@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.a8f5d23e7adf@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.a8f5d23e7adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429625978
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  configurePhase = "meson build --prefix=$out";
> +  buildPhase = "ninja -C build";
> +  installPhase = "ninja -C build install";
> +
> +  meta = with stdenv.lib; {
> +    description = "A daemon to provide haptic (and later more) feedback on events";
> +    homepage = https://source.puri.sm/Librem5/feedbackd;

Please use quotes for URLs (as per RFC45)
