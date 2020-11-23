From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: 5.5.0 -> 5.6.1
Date: Mon, 23 Nov 2020 20:23:21 +0000
Message-ID: <104046.rc528973910@nixpkgs.nixlore.dev>
In-Reply-To: <104046.rc528972991@nixpkgs.nixlore.dev>
References: <104046@nixpkgs.nixlore.dev> <104046.rc528972991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104046#discussion_r528973910
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
> @@ -28,7 +28,7 @@
>  # Helper function for building a derivation for Franz and forks.
>  
>  { pname, name, version, src, meta }:
> -stdenv.mkDerivation {

They were required to make the newest version of Franz work - it would otherwise exit when launched failing to load `libstdc++.so`.
