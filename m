From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: add release
Date: Fri, 29 Jan 2021 22:12:04 +0000
Message-ID: <111201.rc567121843@nixpkgs.nixlore.dev>
In-Reply-To: <111201.rc567093722@nixpkgs.nixlore.dev>
References: <111201@nixpkgs.nixlore.dev> <111201.rc567093722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111201#discussion_r567121843
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chisel/default.nix b/pkgs/tools/networking/chisel/default.nix
> @@ -17,6 +17,10 @@ buildGoModule rec {
>  
>    vendorSha256 = "01wh8fn76jn8hnf7gj759k8dwqrr0p36xmsxfc8dayzinpl10fqv";
>  
> +  postPatch = ''
> +    substituteInPlace share/version.go --replace "0.0.0-src" "${version}"

Thanks, @SuperSandro2000. To late...the [docs](https://nixos.org/manual/nixpkgs/unstable/#ssec-go-common-attributes) would have shown me the exact example for the case here.
