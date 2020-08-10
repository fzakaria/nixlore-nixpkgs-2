From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 10:49:52 +0000
Message-ID: <94197.rc467824116@nixpkgs.nixlore.dev>
In-Reply-To: <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.patch.a8a7185795f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467824116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lottieconverter/default.nix b/pkgs/tools/misc/lottieconverter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -v dist/Release/GNU-Linux/lottieconverter $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/sot-tech/LottieConverter/";
> +    description = "Lottie converter utility";
> +    license = licenses.lgpl21;

`lgpl21` is unclear, use `lgpl21Plus` or `lgpl21Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
