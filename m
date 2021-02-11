From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfpgaloader: init at 0.2.1
Date: Thu, 11 Feb 2021 02:51:27 +0000
Message-ID: <112618.rc574224554@nixpkgs.nixlore.dev>
In-Reply-To: <112618.rc574221231@nixpkgs.nixlore.dev>
References: <112618@nixpkgs.nixlore.dev> <112618.rc574221231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112618#discussion_r574224554
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/openfpgaloader/default.nix b/pkgs/development/tools/misc/openfpgaloader/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    libusb
> +    udev
> +  ];
> +
> +  meta = with lib; {
> +    description = "Universal utility for programming FPGAs";
> +    homepage = "https://github.com/trabucayre/openFPGALoader";
> +    license = licenses.agpl3;

agpl3Only. Fixed.
