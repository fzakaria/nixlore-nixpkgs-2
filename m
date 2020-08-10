From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Mon, 10 Aug 2020 11:11:24 +0000
Message-ID: <94197.rc467833486@nixpkgs.nixlore.dev>
In-Reply-To: <94197.rc467824116@nixpkgs.nixlore.dev>
References: <94197@nixpkgs.nixlore.dev> <94197.rc467824116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197#discussion_r467833486
X-GitHub-Login: CRTified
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

Will switch to `lgpl21Plus`, as the license contains ["or (at your option) any later version."](https://github.com/sot-tech/LottieConverter/blob/master/lottie_export.cpp#L7)
