From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcp: renamed from qr-filetransfer, unstable-2018-10-22 -> 0.6.4
Date: Wed, 02 Dec 2020 15:50:11 +0000
Message-ID: <98494.rc534274776@nixpkgs.nixlore.dev>
In-Reply-To: <98494.rc528564287@nixpkgs.nixlore.dev>
References: <98494@nixpkgs.nixlore.dev> <98494.rc528564287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98494#discussion_r534274776
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/qrcp/default.nix b/pkgs/tools/networking/qrcp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      qrcp binds a web server to the address of your Wi-Fi network
> +      interface on a random port and creates a handler for it. The default
> +      handler serves the content and exits the program when the transfer is
> +      complete.
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;

Is it? from https://nixos.org/manual/nixpkgs/stable/index.html#sec-standard-meta-attributes

> If no platform is specified, the package does not have prebuilt binaries

Removed the newline.
