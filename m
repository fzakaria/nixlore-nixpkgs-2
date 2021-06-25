From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protege-distribution: refactor patching process and icon generation
Date: Fri, 25 Jun 2021 12:59:00 +0000
Message-ID: <128027.rc658744055@nixpkgs.nixlore.dev>
In-Reply-To: <128027.patch.0cd20c12ec2a@nixpkgs.nixlore.dev>
References: <128027@nixpkgs.nixlore.dev> <128027.patch.0cd20c12ec2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128027#discussion_r658744055
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/protege-distribution/default.nix b/pkgs/development/web/protege-distribution/default.nix
> @@ -1,4 +1,8 @@
> -{ lib, stdenv, fetchurl, unzip, jre8, copyDesktopItems, makeDesktopItem }:
> +{ lib, stdenv, fetchurl, unzip, jre8

Some reviewers prefer having either everything on single line or everything in its own line, but not mixed - nitpick
