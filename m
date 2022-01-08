From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-ucm-conf: 1.2.5.1 -> 1.2.6.3
Date: Sat, 08 Jan 2022 20:21:27 +0000
Message-ID: <154038.rc780705491@nixpkgs.nixlore.dev>
In-Reply-To: <154038.patch.2af27e443f3e@nixpkgs.nixlore.dev>
References: <154038@nixpkgs.nixlore.dev> <154038.patch.2af27e443f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154038#discussion_r780705491
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/alsa-project/alsa-ucm-conf/default.nix b/pkgs/os-specific/linux/alsa-project/alsa-ucm-conf/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "alsa-ucm-conf-${version}";

Please, update this to pname+version convention.
