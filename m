From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Wed, 06 Sep 2023 22:37:11 +0000
Message-ID: <253561.rc1317899972@nixpkgs.nixlore.dev>
In-Reply-To: <253561.rc1317552796@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.rc1317552796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1317899972
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, freetype
> +, curl
> +, libglvnd
> +, webkitgtk
> +, pcre
> +}:
> +
> +stdenv.mkDerivation rec {

fixed in https://github.com/NixOS/nixpkgs/pull/253561/commits/a8da2f90d78bc8ce15f5964980a2536e0b14ed16
