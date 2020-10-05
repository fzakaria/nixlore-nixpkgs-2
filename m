From: "ezemtsov" <ezemtsov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iconnconfig: init at 0.5.2-beta
Date: Mon, 05 Oct 2020 10:31:44 +0000
Message-ID: <99598.rc499499754@nixpkgs.nixlore.dev>
In-Reply-To: <99598.rc499434155@nixpkgs.nixlore.dev>
References: <99598@nixpkgs.nixlore.dev> <99598.rc499434155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99598#discussion_r499499754
X-GitHub-Login: ezemtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/iconnconfig/default.nix b/pkgs/applications/audio/iconnconfig/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, fetchgit
> +, qt512
> +, alsaLib
> +, libusb1
> +}:
> +
> +with qt512;

Replaced with libsForQt5 in all-packages
