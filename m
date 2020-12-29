From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Tue, 29 Dec 2020 04:30:22 +0000
Message-ID: <97274.rc549563977@nixpkgs.nixlore.dev>
In-Reply-To: <97274.patch.f335cbd40e54@nixpkgs.nixlore.dev>
References: <97274@nixpkgs.nixlore.dev> <97274.patch.f335cbd40e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97274#discussion_r549563977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -1,14 +1,21 @@
> -{ stdenv, fetchFromGitHub, python2Packages, gnupg1orig, openssl, git }:
> +{ stdenv
> +, fetchFromGitHub
> +, python2Packages

Can this be updated to python3?
