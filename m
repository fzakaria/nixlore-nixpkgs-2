From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Thu, 16 Sep 2021 03:39:42 +0000
Message-ID: <137601.rc709727042@nixpkgs.nixlore.dev>
In-Reply-To: <137601.rc708849362@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.rc708849362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r709727042
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/nix-nss-open-files.patch b/pkgs/development/libraries/glibc/nix-nss-open-files.patch
> @@ -0,0 +1,36 @@
> [...]
> +index 1db9e46127..6cef6b2f4e 100644
> +--- a/nss/nss_files/files-XXX.c
> ++++ b/nss/nss_files/files-XXX.c
> +@@ -40,6 +40,7 @@
> + #define ENTNAME_r	CONCAT(ENTNAME,_r)
> + 
> + #define DATAFILE	"/etc/" DATABASE
> ++#define NIX_DATAFILE "NIX_etc_" DATABASE

Thank you for the suggestion.
