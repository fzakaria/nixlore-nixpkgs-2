From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 16:25:23 +0000
Message-ID: <199709.rc1014656152@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014656152
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -11,13 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libgovirt";
> -  version = "0.3.8";
> +  version = "0.3.9";

https://gitlab.gnome.org/GNOME/libgovirt/-/compare/v0.3.8...v0.3.9

This update probably requires human intervention:

- 2decf236: "Remove autotools files"
- 67f5d178: "Port to rest-1.0 & soup-3.0"
