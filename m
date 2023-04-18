From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom-stable: init at v1.1
Date: Tue, 18 Apr 2023 16:05:35 +0000
Message-ID: <217250.rc1170267235@nixpkgs.nixlore.dev>
In-Reply-To: <217250.patch.2b920e5a082f@nixpkgs.nixlore.dev>
References: <217250@nixpkgs.nixlore.dev> <217250.patch.2b920e5a082f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217250#discussion_r1170267235
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom-stable/default.nix b/pkgs/tools/misc/flashrom-stable/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ libftdi1 libgpiod libjaylink libusb1 pciutils ];
> +
> +  makeFlags = [ "PREFIX=$(out)" "libinstall" ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.flashrom.org";
> +    description = "Utility for reading, writing, erasing and verifying flash ROM chips.";
> +    license = licenses.gpl2;

-Only or -Plus?
