From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpcmd: Init package
Date: Sat, 19 Feb 2022 06:49:46 +0000
Message-ID: <160847.rc810456547@nixpkgs.nixlore.dev>
In-Reply-To: <160847.patch.08394f5666ff@nixpkgs.nixlore.dev>
References: <160847@nixpkgs.nixlore.dev> <160847.patch.08394f5666ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160847#discussion_r810456547
X-GitHub-Login: felixsinger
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

What should I do here if the developers don't specify a version?
