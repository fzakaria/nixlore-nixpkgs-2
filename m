From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Mon, 26 Sep 2022 20:17:47 +0000
Message-ID: <189522.rc980463233@nixpkgs.nixlore.dev>
In-Reply-To: <189522.rc979463452@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.rc979463452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r980463233
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -1,22 +1,20 @@
> -{ lib, stdenv, fetchurl }:
> +{ lib, stdenv, fetchurl, fetchFromGitHub, writeText, bash, msmtp }:

@ajs124 this is correct. I also removed `writeText` which was unused as well.
