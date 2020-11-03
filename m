From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tilp2: init at 1.18
Date: Tue, 03 Nov 2020 01:25:26 +0000
Message-ID: <101796.rc516382621@nixpkgs.nixlore.dev>
In-Reply-To: <101796.rc516248094@nixpkgs.nixlore.dev>
References: <101796@nixpkgs.nixlore.dev> <101796.rc516248094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101796#discussion_r516382621
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libticonv/default.nix b/pkgs/development/libraries/libticonv/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv
> +, fetchurl
> +, pkgconfig

Not strictly necessary IMO since they're literally equal.
