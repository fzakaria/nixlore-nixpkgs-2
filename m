From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpcmd: Init package
Date: Wed, 21 Sep 2022 17:46:07 +0000
Message-ID: <160847.rc976824004@nixpkgs.nixlore.dev>
In-Reply-To: <160847.rc810456547@nixpkgs.nixlore.dev>
References: <160847@nixpkgs.nixlore.dev> <160847.rc810456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160847#discussion_r976824004
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dpcmd/default.nix b/pkgs/tools/misc/dpcmd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, libusb1
> +, pkg-config
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dpcmd";
> +  version = "1.2";

Set the version to `unstable-YYYY-MM-DD`; that's what [I was told to do for the `em100` package](https://github.com/NixOS/nixpkgs/pull/178213#discussion_r912426802).
