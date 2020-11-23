From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcp: renamed from qr-filetransfer, unstable-2018-10-22 -> 0.6.4
Date: Mon, 23 Nov 2020 09:26:15 +0000
Message-ID: <98494.rc528564287@nixpkgs.nixlore.dev>
In-Reply-To: <98494.patch.a32af20cdfaa@nixpkgs.nixlore.dev>
References: <98494@nixpkgs.nixlore.dev> <98494.patch.a32af20cdfaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98494#discussion_r528564287
X-GitHub-Login: SuperSandro2000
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

This is automatically set and the second final new line can be removed.
