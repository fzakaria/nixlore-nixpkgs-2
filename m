From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alda: init at 1.4.2
Date: Fri, 07 Aug 2020 16:41:39 +0000
Message-ID: <91176.rc467150865@nixpkgs.nixlore.dev>
In-Reply-To: <91176.rc443206505@nixpkgs.nixlore.dev>
References: <91176@nixpkgs.nixlore.dev> <91176.rc443206505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91176#discussion_r467150865
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/alda/default.nix b/pkgs/development/interpreters/alda/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, jre }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "alda";
> +  version = "1.4.2";
> +
> +  src = fetchurl {

@markuskowa in this case we download the binary from the github releases page
