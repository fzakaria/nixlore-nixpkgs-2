From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtmqtt: init mdule at 6.5.0
Date: Mon, 17 Apr 2023 13:33:26 +0000
Message-ID: <226606.rc1168703723@nixpkgs.nixlore.dev>
In-Reply-To: <226606.rc1168552057@nixpkgs.nixlore.dev>
References: <226606@nixpkgs.nixlore.dev> <226606.rc1168552057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226606#discussion_r1168703723
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +qtModule rec {
> +  pname = "qtmqtt";
> +  version = "6.4.3";
> +  src = fetchurl {
> +    url = "https://github.com/qt/qtmqtt/archive/refs/tags/v${version}.tar.gz";
> +    sha256 = "P2CpIHVx0ya4eJf/UYFEitJEdCa/Qn7PD1CUCmY4TrE=";
> +    name = "v${version}.tar.gz";

I copied it over when I moved it from `srcs` without thinking... yes it is not necessary.
