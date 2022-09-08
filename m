From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Thu, 08 Sep 2022 17:06:41 +0000
Message-ID: <190312.rc966211261@nixpkgs.nixlore.dev>
In-Reply-To: <190312.r1101076921@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.r1101076921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r966211261
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/debian-hostname/default.nix b/pkgs/tools/networking/debian-hostname/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      utility to set/show the host name or domain name
> +    '';
> +
> +    homepage = "https://tracker.debian.org/pkg/hostname";
> +    license = licenses.gpl2Plus;
> +
> +    maintainers = with maintainers; [ ];

Each package should have a maintainer. Feel free to [add yourself yourself to maintainers list (in a separate commit)](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) and put your name here.
