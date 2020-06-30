From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Tue, 30 Jun 2020 20:02:37 +0000
Message-ID: <91882.rc447945848@nixpkgs.nixlore.dev>
In-Reply-To: <91882.patch.f25079d967bc@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev> <91882.patch.f25079d967bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#discussion_r447945848
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -54,6 +62,8 @@ let unwrapped = stdenv.mkDerivation rec {
>      "--disable-meanwhile"
>      "--disable-nm"
>      "--disable-tcl"
> +    "--disable-gtkspell"
> +    "--disable-vv"

The combination of always disabling gtkspell with sometimes passing it is weird, but it's possible that overall the flags need revising.
