From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Fri, 22 Jan 2021 10:48:16 +0000
Message-ID: <110454.rc562547806@nixpkgs.nixlore.dev>
In-Reply-To: <110454.rc562529995@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.rc562529995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r562547806
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,58 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +
> +, legacy ? false
> +, libinput
> +, libudev

odd, builds here with and without it (i think i added it before libinput)
but pkgs.libudev is defined... (-> udev -> systemd)
