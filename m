From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] em100: init at unstable-2022-05-02-86631c9
Date: Sun, 03 Jul 2022 03:58:54 +0000
Message-ID: <178213.rc912426802@nixpkgs.nixlore.dev>
In-Reply-To: <178213.patch.957838ed5747@nixpkgs.nixlore.dev>
References: <178213@nixpkgs.nixlore.dev> <178213.patch.957838ed5747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178213#discussion_r912426802
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/em100/default.nix b/pkgs/misc/drivers/em100/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +, curl
> +, pkgconfig
> +, libusb
> +, fetchgit
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "em100";
> +  version = "unstable-2022may02-86631c9";   # upstream does not appear to have formal releases

We use ` = "unstable-2022-05-02";` in nixpkgs
