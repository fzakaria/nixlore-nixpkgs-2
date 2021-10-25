From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Mon, 25 Oct 2021 17:05:15 +0000
Message-ID: <139657.rc735796929@nixpkgs.nixlore.dev>
In-Reply-To: <139657.rc735782666@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev> <139657.rc735782666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#discussion_r735796929
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-nm/default.nix b/pkgs/desktops/plasma-5/plasma-nm/default.nix
> @@ -24,10 +24,6 @@ mkDerivation {
>      mobile-broadband-provider-info openconnect
>    ];
>    patches = [
> -    (substituteAll {

mobile-broadband path is now fetched from CMake, instead of being hardcoded; this makes it work ootb on nixos
