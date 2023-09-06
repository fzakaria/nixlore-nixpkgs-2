From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 22:17:00 +0000
Message-ID: <253579.rc1317885238@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317295999@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317295999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317885238
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +# Testing this requires a Thinkpad or the presense of /proc/acpi/ibm/fan
> +stdenv.mkDerivation rec {

https://github.com/NixOS/nixpkgs/pull/253579/commits/c05c27ebbde2dbdb49c232b57f109f4755050999
