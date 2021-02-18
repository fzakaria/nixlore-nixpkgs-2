From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Thu, 18 Feb 2021 04:32:05 +0000
Message-ID: <93401.rc578126165@nixpkgs.nixlore.dev>
In-Reply-To: <93401.rc578123996@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.rc578123996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r578126165
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, fetchFromGitHub, autoconf, automake, which, libtool, pkgconfig }:

thanks, fixed

i think i added all those because they are needed for the build to succeed. i don't remember...
