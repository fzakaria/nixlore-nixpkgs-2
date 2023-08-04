From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Fri, 04 Aug 2023 14:38:56 +0000
Message-ID: <247042.rc1284511694@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1284339924@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1284339924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1284511694
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, blackmagicDesktopVideo
> +, kernel
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "decklink";
> +  major = "12.5";
> +  version = "${major}a15";

Automatic updates are not _really_ easily possible though, because of that whole fetcher mess.
