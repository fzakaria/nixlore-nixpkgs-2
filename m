From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Sun, 20 Aug 2023 19:00:25 +0000
Message-ID: <179713.rc1299421589@nixpkgs.nixlore.dev>
In-Reply-To: <179713.rc1299421431@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.rc1299421431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1299421589
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    longDescription = ''
> +      This is a fork of OpenOCD by Raspberry Pi,
> +      which brings support to the rp2040 microcontroller.
> +    '';
> +    homepage = "https://github.com/raspberrypi/openocd";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ lu15w1r7h ];
> +    platforms = platforms.unix;

oops forgot to push the change.
