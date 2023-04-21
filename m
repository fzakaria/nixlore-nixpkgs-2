From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom-stable: init at v1.1
Date: Fri, 21 Apr 2023 09:36:50 +0000
Message-ID: <217250.rc1173563434@nixpkgs.nixlore.dev>
In-Reply-To: <217250.rc1173504666@nixpkgs.nixlore.dev>
References: <217250@nixpkgs.nixlore.dev> <217250.rc1173504666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217250#discussion_r1173563434
X-GitHub-Login: felixsinger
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
> +    license = with licenses; [ gpl2 gpl2Plus ];

I added both by intention. Not everything is licensed with GPL2+ but parts of it. Just saying GPL2+ implies GPL2 but also others, which does not apply to everything. So I thought this way it's more clear.
