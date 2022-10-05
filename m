From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-language-server: init at 0.7.1
Date: Wed, 05 Oct 2022 03:36:47 +0000
Message-ID: <194520.rc987510132@nixpkgs.nixlore.dev>
In-Reply-To: <194520.patch.85fa4ac03e9b@nixpkgs.nixlore.dev>
References: <194520@nixpkgs.nixlore.dev> <194520.patch.85fa4ac03e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194520#discussion_r987510132
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, buildGoModule, fetchFromGitHub }:
> +
> +{
> +  pkg = buildGoModule rec {

have you ever read the manuals?
