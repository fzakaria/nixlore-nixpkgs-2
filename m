From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] martian-mono: init at 0.9.1
Date: Sun, 20 Nov 2022 18:51:23 +0000
Message-ID: <193637.rc1027335817@nixpkgs.nixlore.dev>
In-Reply-To: <193637.rc984606141@nixpkgs.nixlore.dev>
References: <193637@nixpkgs.nixlore.dev> <193637.rc984606141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193637#discussion_r1027335817
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/martian-mono/default.nix b/pkgs/data/fonts/martian-mono/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "martian-mono";
> +  version = "0.9.1";
> +
> +  src = fetchzip {

Hi, thank a lot for your review, and sorry for the delay!
I'm using `fetchzip` because it's fetching the binary font release. Certainly building the font from source could be better, but I'm not familiar with building fonts from glyphs.
