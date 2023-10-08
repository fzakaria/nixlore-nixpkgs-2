From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 08 Oct 2023 16:58:35 +0000
Message-ID: <259629.rc1349746511@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1349746511
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/smuview/default.nix b/pkgs/applications/science/electronics/smuview/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    pcre
> +    qtsvg
> +    qwt
> +  ] ++ lib.optionals stdenv.isLinux [
> +    bluez
> +    util-linux
> +    libselinux
> +    libsepol

Same here.
