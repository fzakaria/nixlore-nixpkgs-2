From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Wed, 04 May 2022 19:09:00 +0000
Message-ID: <103909.rc865184877@nixpkgs.nixlore.dev>
In-Reply-To: <103909.rc865170677@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.rc865170677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r865184877
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -64,10 +68,12 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = {
> -    description = "A cross platform front-end for the Transmission Bit-Torrent client";
> +    description =
> +      "A cross platform front-end for the Transmission Bit-Torrent client";

yeah I hate the formatting nixfmt had me use but I assumed it was a strict thing... I'll be sure to stop using and stick to my taste from now on :)
