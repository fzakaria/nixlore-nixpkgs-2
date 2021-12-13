From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Mon, 13 Dec 2021 09:02:48 +0000
Message-ID: <137003.rc767525182@nixpkgs.nixlore.dev>
In-Reply-To: <137003.rc706612491@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.rc706612491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r767525182
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  arch = "amd64";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_${arch}.deb";
> +    sha256 = "0fq4gb4pib5bm5bdh9qr1xszzwn8ryar0n3a32s333zq5hpv9xb4";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

Thanks.
