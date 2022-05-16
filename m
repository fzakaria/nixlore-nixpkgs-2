From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpmmanager: fix build, switch to Qt5
Date: Mon, 16 May 2022 20:21:47 +0000
Message-ID: <172833.rc874123470@nixpkgs.nixlore.dev>
In-Reply-To: <172833.rc873588104@nixpkgs.nixlore.dev>
References: <172833@nixpkgs.nixlore.dev> <172833.rc873588104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172833#discussion_r874123470
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
> @@ -8,12 +8,24 @@ stdenv.mkDerivation rec {
>      owner = "Rohde-Schwarz";
>      repo = "TPMManager";
>      rev = "v${version}";
> -    sha256 = "sha256-JKYG+I/tZ+0NDmHcIgKV6eGrjbPvPQKPo0sE/zBlLY4=";
> +    sha256 = "sha256-UZYn4ssbvLpdB0DssT7MXqQZCu1KkLf/Bsb45Rvgm+E=";

I can confirm, that the new hash is correct. No idea where I got mine from.
