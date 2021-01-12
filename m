From: "reyman" <reyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpile: 1.0.0rc2 -> 1.0.0rc6
Date: Tue, 12 Jan 2021 14:49:42 +0000
Message-ID: <97274.rc555828337@nixpkgs.nixlore.dev>
In-Reply-To: <97274.rc549563977@nixpkgs.nixlore.dev>
References: <97274@nixpkgs.nixlore.dev> <97274.rc549563977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97274#discussion_r555828337
X-GitHub-Login: reyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -1,14 +1,21 @@
> -{ stdenv, fetchFromGitHub, python2Packages, gnupg1orig, openssl, git }:
> +{ stdenv
> +, fetchFromGitHub
> +, python2Packages

I'm not sure about that, mailpile 1.0 target python 3+, actually don't know where dev are on this point, i ask here : https://github.com/mailpile/Mailpile/issues/160
