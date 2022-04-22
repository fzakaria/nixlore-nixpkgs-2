From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Fri, 22 Apr 2022 06:00:30 +0000
Message-ID: <169645.rc855790949@nixpkgs.nixlore.dev>
In-Reply-To: <169645.patch.40733622e731@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev> <169645.patch.40733622e731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#discussion_r855790949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-shell/default.nix b/pkgs/tools/security/yubihsm-shell/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, openssl
> +, libusb

error: Function called without required argument "libusb" at /home/jtojnar/Projects/nixpkgs/pkgs/tools/security/yubihsm-shell/default.nix:6, did you mean "librsb", "libusb1" or "ibus"?
