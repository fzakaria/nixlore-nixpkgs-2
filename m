From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 20 Dec 2022 15:41:11 +0000
Message-ID: <192285.rc1053458913@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1052688865@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1052688865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1053458913
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/emoji/blobs_gg.nix b/pkgs/servers/akkoma/emoji/blobs_gg.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {

Thanks! I’ll try that.
