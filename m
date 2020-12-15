From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 15 Dec 2020 11:32:58 +0000
Message-ID: <106599.rc543267025@nixpkgs.nixlore.dev>
In-Reply-To: <106599.rc543173366@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.rc543173366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r543267025
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/pkgs/srcs.nix b/pkgs/applications/radio/gnuradio/pkgs/srcs.nix
> @@ -0,0 +1,112 @@
> +{ lib
> +, ver
> +, pkgs
> +}:
> +
> +let
> +  knownSrcs = {

OK, let's give it try.  The osmosdr derivation does not look that bad. 
The Python ecosystem has the same problems to handle. There one can disable a library for a specific version: `disabled = !isPy3k;` Can we do something similar?
