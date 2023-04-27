From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbook: init at 1.4.6
Date: Thu, 27 Apr 2023 08:22:16 +0000
Message-ID: <228401.rc1178793639@nixpkgs.nixlore.dev>
In-Reply-To: <228401.rc1178445061@nixpkgs.nixlore.dev>
References: <228401@nixpkgs.nixlore.dev> <228401.rc1178445061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228401#discussion_r1178793639
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/termbook/default.nix b/pkgs/tools/text/termbook/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, rustPlatform }:

why rustPlatform first and stdenv last? Is there a convention regarding the order?
