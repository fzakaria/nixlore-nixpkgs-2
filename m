From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 04 Jun 2022 16:22:11 +0000
Message-ID: <175197.rc889589216@nixpkgs.nixlore.dev>
In-Reply-To: <175197.r995929295@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.r995929295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r889589216
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/swaysettings/default.nix b/pkgs/tools/system/swaysettings/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  libxml2,
> +  accountsservice,
> +  gobject-introspection,
> +  dbus
> +}:
> +with pkgs;
> +pkgs.stdenv.mkDerivation rec {
> +  pname = "swaysettings";

Are you using Notepad or whatever? Indent the code.
