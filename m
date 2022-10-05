From: "BattleCh1cken" <BattleCh1cken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-language-server: init at 0.7.1
Date: Wed, 05 Oct 2022 12:35:00 +0000
Message-ID: <194520.rc987869800@nixpkgs.nixlore.dev>
In-Reply-To: <194520.rc987510132@nixpkgs.nixlore.dev>
References: <194520@nixpkgs.nixlore.dev> <194520.rc987510132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194520#discussion_r987869800
X-GitHub-Login: BattleCh1cken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, buildGoModule, fetchFromGitHub }:
> +
> +{
> +  pkg = buildGoModule rec {

Which one?

I'm assuming I did something wrong here but I have no idea what.
